//SAF 5algorithams
// android/src/main/kotlin/com/example/code_wipe/DeviceWipePlugin.kt
package com.example.code_wipe

import android.app.Activity
import android.content.ContentResolver
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.AsyncTask
import android.os.Build
import android.provider.DocumentsContract
import androidx.documentfile.provider.DocumentFile
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.OutputStream
import java.security.SecureRandom
import kotlin.math.min

class DeviceWipePlugin : FlutterPlugin, MethodChannel.MethodCallHandler, ActivityAware {
    private lateinit var channel: MethodChannel
    private var activity: Activity? = null
    private var context: Context? = null

    private val SAF_REQUEST_CODE = 8412
    private var pendingResult: MethodChannel.Result? = null
    private var lastPickRequestId = 0

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, "com.example.code_wipe/wipe")
        channel.setMethodCallHandler(this)
    }

    // ActivityAware
    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        activity = binding.activity
        binding.addActivityResultListener { requestCode, resultCode, data ->
            if (requestCode == SAF_REQUEST_CODE) {
                if (data == null) {
                    // user cancelled
                    pendingResult?.success(null)
                    pendingResult = null
                    return@addActivityResultListener false
                }
                val treeUri: Uri? = data.data
                if (treeUri != null) {
                    // persist permissions
                    val takeFlags = (Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION)
                    try {
                        activity?.contentResolver?.takePersistableUriPermission(treeUri, takeFlags)
                    } catch (e: Exception) {
                        // ignore
                    }
                    pendingResult?.success(treeUri.toString())
                    pendingResult = null
                } else {
                    pendingResult?.success(null)
                    pendingResult = null
                }
                return@addActivityResultListener true
            }
            false
        }
    }

    override fun onDetachedFromActivityForConfigChanges() { activity = null }
    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) { activity = binding.activity }
    override fun onDetachedFromActivity() { activity = null }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "pickSafDirectory" -> {
                pickSafDirectory(result)
            }
            "getDisplayNameForTree" -> {
                val args = call.arguments as? Map<*, *>
                val treeUriStr = args?.get("treeUri") as? String
                val name = treeUriStr?.let { displayNameForTree(Uri.parse(it)) } ?: "unknown"
                result.success(name)
            }
            "startSafWipe" -> {
                val args = call.arguments as? Map<*, *>
                val treeUriStr = args?.get("treeUri") as? String
                val mode = args?.get("mode") as? String ?: "singlepass"
                val deviceType = args?.get("deviceType") as? String ?: "Unknown"
                if (treeUriStr == null) {
                    result.error("NO_URI", "No treeUri provided", null)
                    return
                }
                // start background wipe task
                val uri = Uri.parse(treeUriStr)
                SafWipeTask(context!!, channel, uri, mode, deviceType).executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR)
                result.success(true)
            }
            else -> result.notImplemented()
        }
    }

    private fun pickSafDirectory(result: MethodChannel.Result) {
        val act = activity
        if (act == null) {
            result.error("NO_ACTIVITY", "Activity is null", null)
            return
        }
        pendingResult = result
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE)
        intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_GRANT_WRITE_URI_PERMISSION)
        // Optionally: start at external storage root on Android R+ by setting initialUri
        try {
            act.startActivityForResult(intent, SAF_REQUEST_CODE)
        } catch (e: Exception) {
            pendingResult = null
            result.error("INTENT_ERROR", "Failed to start SAF picker: ${e.message}", null)
        }
    }

    private fun displayNameForTree(uri: Uri): String {
        try {
            val doc = DocumentFile.fromTreeUri(context!!, uri)
            if (doc != null && doc.name != null) return doc.name!!
        } catch (e: Exception) {
            // ignore
        }
        // fallback to URI short segment
        val seg = uri.path ?: return uri.toString()
        val parts = seg.split(":")
        return if (parts.isNotEmpty()) parts.last() else uri.toString()
    }

    // Background AsyncTask doing SAF wipe
    private class SafWipeTask(
        val context: Context,
        val channel: MethodChannel,
        val treeUri: Uri,
        val mode: String,
        val deviceType: String
    ) : AsyncTask<Void, Map<String, Any>, Boolean>() {

        private val CHUNK: Int = 1024 * 1024 // 1MB
        override fun doInBackground(vararg params: Void?): Boolean {
            try {
                val resolver = context.contentResolver
                val root = DocumentFile.fromTreeUri(context, treeUri) ?: return false

                // 1) collect all files (recursively)
                val files = mutableListOf<DocumentFile>()
                collectFiles(root, files)

                val totalFiles = files.size
                if (totalFiles == 0) {
                    // nothing to do - still report complete
                    publishProgress(createProgress(0, 100, 0, "No files to wipe"))
                    // send completion event
                    val completionMap = mapOf(
                        "pass" to 0,
                        "progress" to 100,
                        "status" to "completed_no_format",
                        "recommendedPartition" to "MBR/GPT",
                        "recommendedFilesystem" to "FAT32"
                    )
                    publishProgress(completionMap)
                    return true
                }

                // Choose passes based on mode
                val passes = when (mode) {
                    "dod" -> listOf("0xFF", "0x00", "random")
                    "nist" -> listOf("0x00")
                    "gutmann" -> listOf("random", "0x55", "0xAA", "random")
                    "codewipe" -> listOf("0x00", "0xFF") // NEW: CODEWIPE => pass1 zeros, pass2 0xFF
                    else -> listOf("0x00")
                }

                val secureRandom = SecureRandom()

                var processed = 0
                var passIndex = 0
                for (pass in passes) {
                    passIndex++
                    for (f in files) {
                        if (!f.isFile) {
                            processed++
                            continue
                        }
                        // Overwrite file
                        try {
                            // open output stream in "rwt" if possible
                            var out: OutputStream? = null
                            try {
                                out = resolver.openOutputStream(f.uri, "rwt")
                            } catch (e: Exception) {
                                // fallback
                                try {
                                    out = resolver.openOutputStream(f.uri, "wt")
                                } catch (e2: Exception) {
                                    out = resolver.openOutputStream(f.uri)
                                }
                            }
                            if (out != null) {
                                val size = try { f.length() } catch (e: Exception) { 0L }
                                var remaining = if (size > 0) size else 0L
                                // If size unknown, do a single pass write of a few MB then truncate by deleting/recreating
                                if (remaining <= 0) {
                                    // attempt: write a small random chunk to ensure file content changed
                                    val buffer = ByteArray(min(CHUNK, 32 * 1024))

                                    when (pass) {
                                        "random" -> secureRandom.nextBytes(buffer)
                                        "0xFF" -> buffer.fill(0xFF.toByte())
                                        "0x00" -> buffer.fill(0x00)
                                        "0x55" -> buffer.fill(0x55.toByte())
                                        "0xAA" -> buffer.fill(0xAA.toByte())
                                        else -> buffer.fill(0x00)
                                    }
                                    try {
                                        out.write(buffer)
                                        out.flush()
                                    } catch (e: Exception) {
                                        // ignore
                                    } finally {
                                        try { out.close() } catch (e: Exception) {}
                                    }
                                } else {
                                    val chunk = ByteArray(CHUNK)
                                    while (remaining > 0) {
                                        val toWrite = min(CHUNK.toLong(), remaining).toInt()
                                        when (pass) {
                                            "random" -> secureRandom.nextBytes(chunk)
                                            "0xFF" -> chunk.fill(0xFF.toByte())
                                            "0x00" -> chunk.fill(0x00)
                                            "0x55" -> chunk.fill(0x55.toByte())
                                            "0xAA" -> chunk.fill(0xAA.toByte())
                                            else -> chunk.fill(0x00)
                                        }
                                        try {
                                            out.write(chunk, 0, toWrite)
                                        } catch (e: Exception) {
                                            break
                                        }
                                        remaining -= toWrite
                                    }
                                    try {
                                        out.flush()
                                    } catch (e: Exception) {}
                                    try { out.close() } catch (e: Exception) {}
                                }
                            }
                        } catch (e: Exception) {
                            // ignore and continue
                        } finally {
                            // After overwrite pass, we'll only delete after all passes complete
                        }

                        processed++
                        // publish progress as percent of files processed in this pass compared to total*passes
                        val overallIndex = (passIndex - 1) * totalFiles + processed
                        val overallTotal = passes.size * totalFiles
                        val percent = ((overallIndex.toDouble() / overallTotal.toDouble()) * 100.0).toInt()
                        publishProgress(createProgress(passIndex, percent, processed, "Wiping pass $passIndex file ${f.name ?: ""}"))
                    }
                }

                // After passes, delete files
                var delProcessed = 0
                for (f in files) {
                    try {
                        f.delete()
                    } catch (e: Exception) {
                        // ignore
                    }
                    delProcessed++
                    val percent = ((delProcessed.toDouble() / totalFiles.toDouble()) * 100.0).toInt()
                    publishProgress(createProgress(passes.size + 1, percent, delProcessed, "Deleting file ${f.name ?: ""}"))
                }

                // Finally attempt to remove empty directories (post-order)
                deleteEmptyDirsRecursive(root)

                // Completion event (non-root path -> recommend partition/filesystem; don't attempt formatting here)
                val completionMap = mapOf(
                    "pass" to passes.size + 1,
                    "progress" to 100,
                    "status" to "completed_no_format",
                    "recommendedPartition" to "MBR/GPT",
                    "recommendedFilesystem" to "FAT32"
                )
                publishProgress(completionMap)
                return true
            } catch (e: Exception) {
                // report error via progress
                val err = mapOf("pass" to -1, "progress" to 0, "status" to "error: ${e.message}")
                publishProgress(err)
                return false
            }
        }

        override fun onProgressUpdate(vararg values: Map<String, Any>) {
            for (m in values) {
                channel.invokeMethod("onWipeProgress", m)
            }
        }

        private fun createProgress(pass: Int, progress: Int, index: Int, status: String): Map<String, Any> {
            return mapOf(
                "pass" to pass,
                "progress" to progress,
                "index" to index,
                "status" to status
            )
        }

        private fun collectFiles(df: DocumentFile, out: MutableList<DocumentFile>) {
            if (df.isFile) {
                out.add(df)
                return
            }
            val list = df.listFiles()
            for (c in list) {
                if (c.isDirectory) collectFiles(c, out) else out.add(c)
            }
        }

        private fun deleteEmptyDirsRecursive(df: DocumentFile) {
            if (!df.isDirectory) return
            val list = df.listFiles()
            for (c in list) {
                if (c.isDirectory) deleteEmptyDirsRecursive(c)
            }
            // after children processed, if directory empty delete
            val after = df.listFiles()
            if (after.isEmpty()) {
                try { df.delete() } catch (e: Exception) {}
            }
        }
    }
}
