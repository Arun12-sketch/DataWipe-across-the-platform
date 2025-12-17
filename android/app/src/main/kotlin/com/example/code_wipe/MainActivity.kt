
// // package com.example.code_wipe

// // import io.flutter.embedding.android.FlutterActivity
// // import io.flutter.embedding.engine.FlutterEngine

// // class MainActivity : FlutterActivity() {
// //     override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
// //         super.configureFlutterEngine(flutterEngine)
// //         // register plugin instance so your MethodChannel is available on startup
// //         flutterEngine.plugins.add(DeviceWipePlugin())
// //     }
// // }
// package com.example.code_wipe

// import android.content.ContentValues
// import android.os.Build
// import android.provider.MediaStore
// import io.flutter.embedding.android.FlutterActivity
// import io.flutter.embedding.engine.FlutterEngine
// import io.flutter.plugin.common.MethodChannel

// class MainActivity : FlutterActivity() {

//     private val downloadChannel = "com.example.codewipe/downloads"

//     override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
//         super.configureFlutterEngine(flutterEngine)

//         // Register your existing plugin
//         flutterEngine.plugins.add(DeviceWipePlugin())

//         // ============================
//         // DOWNLOAD CHANNEL FOR ANDROID
//         // ============================
//         MethodChannel(
//             flutterEngine.dartExecutor.binaryMessenger,
//             downloadChannel
//         ).setMethodCallHandler { call, result ->

//             if (call.method == "saveToDownloads") {
//                 val fileName = call.argument<String>("fileName")
//                 val bytes = call.argument<ByteArray>("bytes")

//                 if (fileName == null || bytes == null) {
//                     result.error("INVALID_ARGS", "Missing fileName or bytes", null)
//                     return@setMethodCallHandler
//                 }

//                 try {
//                     val resolver = applicationContext.contentResolver

//                     val contentValues = ContentValues().apply {
//                         put(MediaStore.Downloads.DISPLAY_NAME, fileName)
//                         put(MediaStore.Downloads.MIME_TYPE, "image/png")
//                         put(MediaStore.Downloads.IS_PENDING, 0)
//                     }

//                     val uri = resolver.insert(
//                         MediaStore.Downloads.EXTERNAL_CONTENT_URI,
//                         contentValues
//                     )

//                     if (uri != null) {
//                         resolver.openOutputStream(uri)?.use { output ->
//                             output.write(bytes)
//                         }

//                         result.success(uri.toString())  // return saved file URI
//                     } else {
//                         result.error("SAVE_FAILED", "Unable to save file", null)
//                     }

//                 } catch (e: Exception) {
//                     result.error("ERROR", e.message, null)
//                 }
//             }
//         }
//     }
// }
package com.example.code_wipe

import android.content.ContentValues
import android.os.Build
import android.provider.MediaStore
import io.flutter.embedding.android.FlutterFragmentActivity   // ✅ IMPORTANT FIX
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {   // ✅ FIXED HERE

    private val downloadChannel = "com.example.codewipe/downloads"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Register your existing plugin
        flutterEngine.plugins.add(DeviceWipePlugin())

        // ============================
        // DOWNLOAD CHANNEL FOR ANDROID
        // ============================
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            downloadChannel
        ).setMethodCallHandler { call, result ->

            if (call.method == "saveToDownloads") {
                val fileName = call.argument<String>("fileName")
                val bytes = call.argument<ByteArray>("bytes")

                if (fileName == null || bytes == null) {
                    result.error("INVALID_ARGS", "Missing fileName or bytes", null)
                    return@setMethodCallHandler
                }

                try {
                    val resolver = applicationContext.contentResolver

                    val contentValues = ContentValues().apply {
                        put(MediaStore.Downloads.DISPLAY_NAME, fileName)
                        put(MediaStore.Downloads.MIME_TYPE, "image/png")
                        put(MediaStore.Downloads.IS_PENDING, 0)
                    }

                    val uri = resolver.insert(
                        MediaStore.Downloads.EXTERNAL_CONTENT_URI,
                        contentValues
                    )

                    if (uri != null) {
                        resolver.openOutputStream(uri)?.use { output ->
                            output.write(bytes)
                        }

                        result.success(uri.toString())  // return saved file URI
                    } else {
                        result.error("SAVE_FAILED", "Unable to save file", null)
                    }

                } catch (e: Exception) {
                    result.error("ERROR", e.message, null)
                }
            }
        }
    }
}
