// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class ChatbotScreen extends StatefulWidget {
//   const ChatbotScreen({super.key});

//   @override
//   State<ChatbotScreen> createState() => _ChatbotScreenState();
// }

// class _ChatbotScreenState extends State<ChatbotScreen> {
//   final TextEditingController _controller = TextEditingController();

//   // Chat history stored locally
//   List<Map<String, String>> messages = [];

//   bool isSending = false;

//   // THEMING (MATCHES ANDROID WIPE SCREEN)
//   static const Color bgColor = Color(0xFFF6F6F6);
//   static const Color bubbleUser = Color(0xFF0D5A2A);
//   static const Color bubbleBot = Colors.white;
//   static const Color navSelected = Color(0xFF0D5A2A);

//   // BACKEND URL (CHANGE IF NEEDED)
//   // final String apiUrl = "http://10.0.2.2:5000/api/chat/text";
//   final String apiUrl = "http://192.168.1.7:5000/api/chat/text";


//   // ========= SEND MESSAGE TO BACKEND =========
//   Future<void> _sendMessage() async {
//     final text = _controller.text.trim();
//     if (text.isEmpty) return;

//     // Add user bubble
//     setState(() {
//       messages.add({"role": "user", "text": text});
//       isSending = true;
//       _controller.clear();
//     });

//     try {
//       final response = await http.post(
//         Uri.parse(apiUrl),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "message": text,
//           "history": messages,
//         }),
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         String reply = data["reply"] ?? "No response from bot.";

//         setState(() {
//           messages.add({"role": "bot", "text": reply});
//         });
//       } else {
//         setState(() {
//           messages.add({
//             "role": "bot",
//             "text": "Server error: ${response.statusCode}"
//           });
//         });
//       }
//     } catch (e) {
//       setState(() {
//         messages.add({
//           "role": "bot",
//           "text": "Network error: $e"
//         });
//       });
//     } finally {
//       setState(() => isSending = false);
//     }
//   }

//   // ========= BUILD UI =========
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bgColor,
//       appBar: buildTopAppBar(),
//       bottomNavigationBar: buildBottomNav(),
//       body: Column(
//         children: [
//           Expanded(child: buildChatArea()),
//           buildInputBar(),
//           const SizedBox(height: 10),
//         ],
//       ),
//     );
//   }

//   // ========= APP BAR =========
//   AppBar buildTopAppBar() {
//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 0.4,
//       titleSpacing: 0,
//       title: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Image.asset("assets/images/1.png", height: 32),
//           const SizedBox(width: 6),
//           const Text(
//             "BharatWipe Chatbot",
//             style: TextStyle(
//               fontSize: 20,
//               color: Colors.black,
//               fontWeight: FontWeight.w600,
//             ),
//           )
//         ],
//       ),
//       actions: const [
//         SizedBox(width: 14),
//       ],
//     );
//   }

//   // ========= CHAT MESSAGE LIST =========
//   Widget buildChatArea() {
//     return ListView.builder(
//       padding: const EdgeInsets.all(16),
//       itemCount: messages.length,
//       itemBuilder: (context, index) {
//         bool isUser = messages[index]["role"] == "user";

//         return Align(
//           alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
//           child: Container(
//             margin: const EdgeInsets.symmetric(vertical: 6),
//             padding: const EdgeInsets.all(12),
//             constraints:
//                 BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
//             decoration: BoxDecoration(
//               color: isUser ? bubbleUser : bubbleBot,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(isUser ? 16 : 2),
//                 topRight: Radius.circular(isUser ? 2 : 16),
//                 bottomLeft: const Radius.circular(16),
//                 bottomRight: const Radius.circular(16),
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.06),
//                   blurRadius: 5,
//                   offset: const Offset(2, 2),
//                 ),
//               ],
//             ),
//             child: Text(
//               messages[index]["text"]!,
//               style: TextStyle(
//                 color: isUser ? Colors.white : Colors.black87,
//                 fontSize: 14,
//                 height: 1.3,
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   // ========= TEXT INPUT BAR =========
//   Widget buildInputBar() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       decoration: const BoxDecoration(color: Colors.white),
//       child: Row(
//         children: [
//           // Input Field
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 14),
//               decoration: BoxDecoration(
//                 color: bgColor,
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: TextField(
//                 controller: _controller,
//                 decoration: const InputDecoration(
//                   border: InputBorder.none,
//                   hintText: "Type your message...",
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),

//           // Send Button
//           GestureDetector(
//             onTap: isSending ? null : _sendMessage,
//             child: CircleAvatar(
//               radius: 24,
//               backgroundColor: bubbleUser,
//               child: isSending
//                   ? const CircularProgressIndicator(color: Colors.white)
//                   : const Icon(Icons.send, color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ========= BOTTOM NAVIGATION =========
//   Widget buildBottomNav() {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           navItem(Icons.dashboard, "Dashboard", "/dashboard"),
//           navItem(Icons.delete_forever, "Wipe Data", "/wipe"),
//           navItem(Icons.card_membership, "Certificates", "/certificates"),
//           navItem(Icons.verified, "Verify", "/verify_certificate"),
//         ],
//       ),
//     );
//   }

//   Widget navItem(IconData icon, String label, String route) {
//     return InkWell(
//       onTap: () => Navigator.pushReplacementNamed(context, route),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 26, color: Colors.black54),
//           const SizedBox(height: 4),
//           Text(label,
//               style: const TextStyle(fontSize: 12, color: Colors.black54)),
//         ],
//       ),
//     );
//   }
// }
// chatbot.dart andriod speak working but linux not working
// import 'dart:io';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_sound/flutter_sound.dart';
// import 'package:flutter_tts/flutter_tts.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:http/http.dart' as http;

// class ChatbotScreen extends StatefulWidget {
//   const ChatbotScreen({super.key});

//   @override
//   State<ChatbotScreen> createState() => _ChatbotScreenState();
// }

// class _ChatbotScreenState extends State<ChatbotScreen> {
//   final List<Map<String, String>> messages = [];
//   final TextEditingController _textController = TextEditingController();

//   FlutterSoundRecorder? _recorder;
//   bool _isRecording = false;

//   final FlutterTts flutterTts = FlutterTts();

//   // Your Flask backend URL
//   String apiBaseUrl = "http://192.168.1.7:5000";

//   @override
//   void initState() {
//     super.initState();
//     _initRecorder();
//   }

//   Future _initRecorder() async {
//     _recorder = FlutterSoundRecorder();

//     await Permission.microphone.request();

//     await _recorder!.openRecorder();
//   }

//   @override
//   void dispose() {
//     _recorder?.closeRecorder();
//     flutterTts.stop();
//     super.dispose();
//   }

//   // ============================================================
//   // SEND TEXT MESSAGE
//   // ============================================================
//   Future<void> sendTextMessage() async {
//     String msg = _textController.text.trim();
//     if (msg.isEmpty) return;

//     setState(() {
//       messages.add({"role": "user", "text": msg});
//     });

//     _textController.clear();

//     try {
//       final response = await http.post(
//         Uri.parse("$apiBaseUrl/api/chat/text"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"message": msg}),
//       );

//       final data = jsonDecode(response.body);
//       String reply = data["reply"] ?? "No reply";

//       setState(() {
//         messages.add({"role": "assistant", "text": reply});
//       });

//       speak(reply);
//     } catch (e) {
//       setState(() {
//         messages.add({
//           "role": "assistant",
//           "text": "❌ Network Error — Could not reach server"
//         });
//       });
//     }
//   }

//   // ============================================================
//   // RECORD AUDIO & SEND
//   // ============================================================
//   Future startRecording() async {
//     if (_isRecording) return;

//     await Permission.microphone.request();

//     Directory temp = await getTemporaryDirectory();
//     String path = "${temp.path}/voice.m4a";

//     await _recorder!.startRecorder(
//       toFile: path,
//       codec: Codec.aacMP4,
//     );

//     setState(() => _isRecording = true);
//   }

//   Future stopRecording() async {
//     if (!_isRecording) return;

//     String? filePath = await _recorder!.stopRecorder();
//     setState(() => _isRecording = false);

//     if (filePath == null) return;

//     File audioFile = File(filePath);
//     await sendAudioMessage(audioFile);
//   }

//   Future sendAudioMessage(File audio) async {
//     setState(() {
//       messages.add({"role": "user", "text": "[🎤 Voice Message]"});
//     });

//     var request =
//         http.MultipartRequest("POST", Uri.parse("$apiBaseUrl/api/chat/voice"));
//     request.files.add(await http.MultipartFile.fromPath("file", audio.path));

//     var response = await request.send();

//     final resBody = await response.stream.bytesToString();
//     final data = jsonDecode(resBody);

//     String reply = data["reply"] ?? "No reply";

//     setState(() {
//       messages.add({"role": "assistant", "text": reply});
//     });

//     speak(reply);
//   }

//   // ============================================================
//   // BOT SPEAKER (TTS)
//   // ============================================================
//   Future speak(String text) async {
//     await flutterTts.stop();
//     await flutterTts.speak(text);
//   }

//   // ============================================================
//   // UI
//   // ============================================================
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F6F6),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0.5,
//         titleSpacing: 0,
//         title: Row(
//           children: [
//             Image.asset("assets/images/1.png", height: 32),
//             const SizedBox(width: 6),
//             const Text(
//               "BharatWipe Chatbot",
//               style: TextStyle(
//                   color: Colors.black,
//                   fontSize: 20,
//                   fontWeight: FontWeight.w600),
//             ),
//           ],
//         ),
//       ),

//       // ==============================
//       // CHAT WINDOW
//       // ==============================
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: messages.length,
//               itemBuilder: (_, i) {
//                 bool isUser = messages[i]["role"] == "user";
//                 return Align(
//                   alignment:
//                       isUser ? Alignment.centerRight : Alignment.centerLeft,
//                   child: Container(
//                     margin: const EdgeInsets.symmetric(vertical: 6),
//                     padding: const EdgeInsets.all(14),
//                     decoration: BoxDecoration(
//                       color: isUser
//                           ? Colors.green.shade100
//                           : Colors.blueGrey.shade100,
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                     child: Text(
//                       messages[i]["text"] ?? "",
//                       style: const TextStyle(fontSize: 16),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),

//           // ==============================
//           // INPUT BAR
//           // ==============================
//           Container(
//             padding: const EdgeInsets.all(10),
//             color: Colors.white,
//             child: Row(
//               children: [
//                 // Voice Record Button
//                 IconButton(
//                   icon: Icon(
//                     _isRecording ? Icons.stop : Icons.mic,
//                     color: _isRecording ? Colors.red : Colors.green,
//                   ),
//                   onPressed:
//                       _isRecording ? stopRecording : startRecording,
//                 ),

//                 // STOP TTS Button
//                 IconButton(
//                   icon: const Icon(Icons.volume_off, color: Colors.red),
//                   onPressed: () async {
//                     await flutterTts.stop();
//                   },
//                 ),

//                 // Text Input
//                 Expanded(
//                   child: TextField(
//                     controller: _textController,
//                     decoration: const InputDecoration(
//                       hintText: "Ask something...",
//                       border: InputBorder.none,
//                     ),
//                   ),
//                 ),

//                 // Send Text Button
//                 IconButton(
//                   icon: const Icon(Icons.send, color: Colors.blue),
//                   onPressed: sendTextMessage,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// lib/chatbot.dart
// chatbot.dart
// import 'dart:io';
// import 'dart:convert';

// import 'package:flutter/foundation.dart'
//     show defaultTargetPlatform, TargetPlatform;
// import 'package:flutter/material.dart';
// import 'package:flutter_sound/flutter_sound.dart';
// import 'package:flutter_tts/flutter_tts.dart'; // Android/iOS ONLY
// import 'package:permission_handler/permission_handler.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:http/http.dart' as http;

// class ChatbotScreen extends StatefulWidget {
//   const ChatbotScreen({super.key});

//   @override
//   State<ChatbotScreen> createState() => _ChatbotScreenState();
// }

// class _ChatbotScreenState extends State<ChatbotScreen> {
//   // Chat storage
//   final List<Map<String, String>> messages = [];
//   final TextEditingController _textController = TextEditingController();
//   final ScrollController _scrollController = ScrollController();

//   // Recorder
//   FlutterSoundRecorder? _recorder;
//   bool _isRecording = false;

//   // TTS (Android ONLY)
//   final FlutterTts _tts = FlutterTts();
//   bool _isSpeaking = false;

//   // Backend URL
//   final String apiUrl = "http://192.168.1.7:5000";

//   // Colors
//   static const Color bgColor = Color(0xFFF6F6F6);
//   static const Color bubbleUser = Color(0xFF0D5A2A);
//   static const Color bubbleBot = Colors.white;

//   @override
//   void initState() {
//     super.initState();
//     _initRecorder();
//   }

//   Future<void> _initRecorder() async {
//     _recorder = FlutterSoundRecorder();
//     await Permission.microphone.request();
//     try {
//       await _recorder!.openRecorder();
//     } catch (e) {
//       debugPrint("Recorder init error: $e");
//     }
//   }

//   @override
//   void dispose() {
//     _recorder?.closeRecorder();
//     _tts.stop();
//     _textController.dispose();
//     super.dispose();
//   }

//   // ----------------------------------------------------------
//   // SEND TEXT MESSAGE
//   // ----------------------------------------------------------
//   Future<void> sendTextMessage() async {
//     String msg = _textController.text.trim();
//     if (msg.isEmpty) return;

//     setState(() => messages.add({"role": "user", "text": msg}));
//     _textController.clear();
//     _scrollToBottom();

//     try {
//       final response = await http.post(
//         Uri.parse("$apiUrl/api/chat/text"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"message": msg}),
//       );

//       final data = jsonDecode(response.body);
//       final reply = (data["reply"] ?? "No reply").toString();

//       setState(() => messages.add({"role": "assistant", "text": reply}));
//       _scrollToBottom();

//       toggleTts(reply);
//     } catch (e) {
//       setState(() => messages.add({
//             "role": "assistant",
//             "text": "❌ Network error: $e"
//           }));
//     }
//   }

//   // ----------------------------------------------------------
//   // VOICE RECORDING
//   // ----------------------------------------------------------
//   Future<void> startRecording() async {
//     if (_isRecording) return;

//     await Permission.microphone.request();

//     final tmp = await getTemporaryDirectory();
//     final path = "${tmp.path}/voice.m4a";

//     await _recorder!.startRecorder(
//       toFile: path,
//       codec: Codec.aacMP4,
//     );

//     setState(() {
//       _isRecording = true;
//       messages.add({"role": "user", "text": "[Recording...]"}); 
//     });

//     _scrollToBottom();
//   }

//   Future<void> stopRecording() async {
//     if (!_isRecording) return;

//     String? filePath = await _recorder!.stopRecorder();

//     setState(() => _isRecording = false);

//     if (filePath == null) return;

//     await sendAudioMessage(File(filePath));
//   }

//   Future<void> sendAudioMessage(File audio) async {
//     _replaceLastUser("[🎤 Voice Message]");

//     var req = http.MultipartRequest("POST", Uri.parse("$apiUrl/api/chat/voice"));
//     req.files.add(await http.MultipartFile.fromPath("file", audio.path));

//     var res = await req.send();
//     var body = await res.stream.bytesToString();
//     var data = jsonDecode(body);

//     final reply = (data["reply"] ?? "No reply").toString();

//     setState(() => messages.add({"role": "assistant", "text": reply}));

//     toggleTts(reply);
//   }

//   void _replaceLastUser(String newText) {
//     for (int i = messages.length - 1; i >= 0; i--) {
//       if (messages[i]["role"] == "user") {
//         setState(() => messages[i]["text"] = newText);
//         return;
//       }
//     }
//   }

//   // ----------------------------------------------------------
//   // TTS (CLEAN OPTION C)
//   // ----------------------------------------------------------

//   Future<void> toggleTts(String? text) async {
//     if (text == null || text.isEmpty) return;

//     // STOP if already speaking
//     if (_isSpeaking) {
//       await _stopTts();
//       return;
//     }

//     _isSpeaking = true;
//     setState(() {});

//     // ANDROID / IOS → flutter_tts
//     if (defaultTargetPlatform == TargetPlatform.android ||
//         defaultTargetPlatform == TargetPlatform.iOS) {
//       try {
//         await _tts.stop();
//         await _tts.speak(text);
//         _tts.setCompletionHandler(() {
//           _isSpeaking = false;
//           setState(() {});
//         });
//       } catch (e) {
//         debugPrint("Android TTS error: $e");
//         _isSpeaking = false;
//         setState(() {});
//       }
//       return;
//     }

//     // LINUX ONLY → system TTS
//     if (defaultTargetPlatform == TargetPlatform.linux) {
//       try {
//         await Process.run("spd-say", [text]);
//       } catch (_) {
//         try {
//           await Process.run("espeak", [text]);
//         } catch (e) {
//           debugPrint("Linux TTS error: $e");
//         }
//       }
//       _isSpeaking = false;
//       setState(() {});
//     }
//   }

//   Future<void> _stopTts() async {
//     _isSpeaking = false;
//     setState(() {});

//     if (defaultTargetPlatform == TargetPlatform.android ||
//         defaultTargetPlatform == TargetPlatform.iOS) {
//       await _tts.stop();
//       return;
//     }

//     // Linux stop
//     try {
//       await Process.run("pkill", ["spd-say"]);
//     } catch (_) {}
//     try {
//       await Process.run("pkill", ["espeak"]);
//     } catch (_) {}
//   }

//   // ----------------------------------------------------------
//   // UI HELPERS
//   // ----------------------------------------------------------
//   void _scrollToBottom() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (!_scrollController.hasClients) return;
//       _scrollController.animateTo(
//         _scrollController.position.maxScrollExtent + 80,
//         duration: const Duration(milliseconds: 250),
//         curve: Curves.easeOut,
//       );
//     });
//   }

//   // ----------------------------------------------------------
//   // UI LAYOUT
//   // ----------------------------------------------------------
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bgColor,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0.5,
//         titleSpacing: 0,
//         title: Row(children: [
//           Image.asset("assets/images/1.png", height: 32),
//           const SizedBox(width: 6),
//           const Text("BharatWipe Chatbot",
//               style: TextStyle(
//                   color: Colors.black,
//                   fontSize: 20,
//                   fontWeight: FontWeight.w600)),
//         ]),
//       ),

//       body: Column(
//         children: [
//           // CHAT AREA
//           Expanded(
//             child: ListView.builder(
//               controller: _scrollController,
//               padding: const EdgeInsets.all(16),
//               itemCount: messages.length,
//               itemBuilder: (_, i) {
//                 final msg = messages[i];
//                 final isUser = msg["role"] == "user";

//                 return Align(
//                   alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
//                   child: Container(
//                     margin: const EdgeInsets.symmetric(vertical: 6),
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: isUser ? bubbleUser : bubbleBot,
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                     child: Text(
//                       msg["text"]!,
//                       style: TextStyle(
//                           color: isUser ? Colors.white : Colors.black87,
//                           fontSize: 14),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),

//           // INPUT BAR
//           Container(
//             padding: const EdgeInsets.all(10),
//             color: Colors.white,
//             child: Row(
//               children: [
//                 // MIC BUTTON
//                 GestureDetector(
//                   onTap: _isRecording ? stopRecording : startRecording,
//                   child: CircleAvatar(
//                     radius: 22,
//                     backgroundColor:
//                         _isRecording ? Colors.red : bubbleUser,
//                     child: Icon(
//                       _isRecording ? Icons.stop : Icons.mic,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),

//                 const SizedBox(width: 10),

//                 // TTS BUTTON
//                 GestureDetector(
//                   onTap: () {
//                     final lastBot = _lastBot();
//                     toggleTts(lastBot);
//                   },
//                   child: CircleAvatar(
//                     radius: 22,
//                     backgroundColor:
//                         _isSpeaking ? Colors.red : bubbleUser,
//                     child: Icon(
//                       _isSpeaking ? Icons.stop : Icons.volume_up,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),

//                 const SizedBox(width: 10),

//                 // TEXT INPUT
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 14),
//                     decoration: BoxDecoration(
//                       color: bgColor,
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                     child: TextField(
//                       controller: _textController,
//                       onSubmitted: (_) => sendTextMessage(),
//                       decoration: const InputDecoration(
//                         border: InputBorder.none,
//                         hintText: "Ask something...",
//                       ),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(width: 10),

//                 // SEND BUTTON
//                 GestureDetector(
//                   onTap: sendTextMessage,
//                   child: CircleAvatar(
//                     radius: 22,
//                     backgroundColor: bubbleUser,
//                     child: const Icon(Icons.send, color: Colors.white),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String? _lastBot() {
//     for (int i = messages.length - 1; i >= 0; i--) {
//       if (messages[i]["role"] == "assistant") {
//         return messages[i]["text"];
//       }
//     }
//     return null;
//   }
// }
import 'dart:io';
import 'dart:convert';

import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:flutter_tts/flutter_tts.dart'; // Android/iOS TTS only
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  // Chat state
  final List<Map<String, String>> messages = [];
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // Recorder
  FlutterSoundRecorder? _recorder;
  bool _isRecording = false;

  // TTS (Android only)
  final FlutterTts _tts = FlutterTts();
  bool _isSpeaking = false;

  // Backend URL
  final String apiUrl = "http://gemini.bharatwipe.online:5000";

  // UI colors
  static const Color bgColor = Color(0xFFF6F6F6);
  static const Color bubbleUser = Color(0xFF0D5A2A);
  static const Color bubbleBot = Colors.white;

  @override
  void initState() {
    super.initState();
    _initRecorder();
  }

  // ============================================================
  // MICROPHONE PERMISSION (ANDROID ONLY — Linux skips)
  // ============================================================
  Future<bool> _ensureMicPermission() async {
    if (defaultTargetPlatform == TargetPlatform.linux) return true;

    final st = await Permission.microphone.status;
    if (st.isGranted) return true;

    final req = await Permission.microphone.request();
    return req.isGranted;
  }

  // ============================================================
  // INITIALIZE RECORDER
  // ============================================================
  Future<void> _initRecorder() async {
    _recorder = FlutterSoundRecorder();
    try {
      await _recorder!.openRecorder();
    } catch (e) {
      debugPrint("Recorder init error: $e");
    }
  }

  @override
  void dispose() {
    _recorder?.closeRecorder();
    _tts.stop();
    super.dispose();
  }

  // ============================================================
  // SEND TEXT MESSAGE
  // ============================================================
  Future<void> sendTextMessage() async {
    final msg = _textController.text.trim();
    if (msg.isEmpty) return;

    setState(() => messages.add({"role": "user", "text": msg}));
    _textController.clear();
    _scrollToBottom();

    try {
      final res = await http.post(
        Uri.parse("$apiUrl/api/chat/text"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"message": msg}),
      );

      final data = jsonDecode(res.body);
      final reply = (data["reply"] ?? "No reply").toString();

      setState(() => messages.add({"role": "assistant", "text": reply}));
      _scrollToBottom();

      toggleTts(reply);
    } catch (e) {
      setState(() => messages.add({
            "role": "assistant",
            "text": "Network error: $e",
          }));
    }
  }

  // ============================================================
  // AUDIO RECORDING
  // ============================================================
  Future<void> startRecording() async {
    if (_isRecording) return;

    final ok = await _ensureMicPermission();
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Microphone permission denied")),
      );
      return;
    }

    try {
      final tmp = await getTemporaryDirectory();
      final path = "${tmp.path}/record_${DateTime.now().millisecondsSinceEpoch}.m4a";

      await _recorder!.startRecorder(
        toFile: path,
        codec: Codec.aacMP4,
      );

      setState(() {
        _isRecording = true;
        messages.add({"role": "user", "text": "[Recording...]"}); 
      });
      _scrollToBottom();
    } catch (e) {
      debugPrint("startRecording error: $e");
    }
  }

  Future<void> stopRecording() async {
    if (!_isRecording) return;

    final path = await _recorder!.stopRecorder();
    setState(() => _isRecording = false);

    if (path == null) return;

    await sendAudioMessage(File(path));
  }

  // Future<void> sendAudioMessage(File audio) async {
  //   _replaceLastUser("[🎤 Voice Message]");

  //   try {
  //     var req = http.MultipartRequest("POST", Uri.parse("$apiUrl/api/chat/voice"));
  //     req.files.add(await http.MultipartFile.fromPath("file", audio.path));

  //     var resp = await req.send();
  //     var body = await resp.stream.bytesToString();
  //     final data = jsonDecode(body);

  //     final reply = (data["reply"] ?? "No reply").toString();

  //     setState(() => messages.add({"role": "assistant", "text": reply}));

  //     toggleTts(reply);
  //   } catch (e) {
  //     setState(() => messages.add({
  //           "role": "assistant",
  //           "text": "Audio error: $e",
  //         }));
  //   }
  // }
  Future<void> sendAudioMessage(File audio) async {
  _replaceLastUser("[🎤 Voice Message]");

  try {
    debugPrint("📤 Sending voice file to server:");
    debugPrint("File path: ${audio.path}");
    debugPrint("File size: ${await audio.length()} bytes");

    var req = http.MultipartRequest(
      "POST",
      Uri.parse("$apiUrl/api/chat/voice"),
    );

    req.files.add(await http.MultipartFile.fromPath("file", audio.path));

    var resp = await req.send();

    debugPrint("✅ Server status code: ${resp.statusCode}");

    var body = await resp.stream.bytesToString();

    debugPrint("📥 RAW Server Response:");
    debugPrint(body);   // ✅ THIS PRINTS IN TERMINAL

    final data = jsonDecode(body);

    final reply = (data["reply"] ?? "No reply").toString();

    debugPrint("🤖 Bot Reply:");
    debugPrint(reply);

    setState(() => messages.add({"role": "assistant", "text": reply}));

    toggleTts(reply);
  } catch (e) {
    debugPrint("❌ Voice Upload Error:");
    debugPrint(e.toString());

    setState(() => messages.add({
          "role": "assistant",
          "text": "Audio error: $e",
        }));
  }
}


  void _replaceLastUser(String txt) {
    for (int i = messages.length - 1; i >= 0; i--) {
      if (messages[i]["role"] == "user") {
        setState(() => messages[i]["text"] = txt);
        return;
      }
    }
  }

  // ============================================================
  // TTS (Android = flutter_tts, Linux = spd-say/espeak)
  // ============================================================
  Future<void> toggleTts(String? text) async {
    if (text == null || text.isEmpty) return;

    // STOP if already speaking
    if (_isSpeaking) {
      await _stopTts();
      return;
    }

    _isSpeaking = true;
    setState(() {});

    // ANDROID & iOS
    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      try {
        await _tts.stop();
        await _tts.speak(text);
        _tts.setCompletionHandler(() {
          _isSpeaking = false;
          setState(() {});
        });
      } catch (e) {
        debugPrint("TTS error: $e");
        _isSpeaking = false;
        setState(() {});
      }
      return;
    }

    // LINUX ONLY → system TTS
    try {
      await Process.run("spd-say", [text]);
    } catch (_) {
      try {
        await Process.run("espeak", [text]);
      } catch (e) {
        debugPrint("Linux espeak error: $e");
      }
    }

    _isSpeaking = false;
    setState(() {});
  }

  Future<void> _stopTts() async {
    _isSpeaking = false;
    setState(() {});

    if (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      await _tts.stop();
      return;
    }

    // LINUX stop
    try {
      await Process.run("pkill", ["spd-say"]);
    } catch (_) {}
    try {
      await Process.run("pkill", ["espeak"]);
    } catch (_) {}
  }

  // ============================================================
  // UI HELPERS
  // ============================================================
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 80,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  String? _lastBot() {
    for (int i = messages.length - 1; i >= 0; i--) {
      if (messages[i]["role"] == "assistant") {
        return messages[i]["text"];
      }
    }
    return null;
  }

  // ============================================================
  // UI BUILD
  // ============================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        titleSpacing: 0,
        title: Row(
          children: [
            Image.asset("assets/images/1.png", height: 32),
            const SizedBox(width: 6),
            const Text(
              "BharatWipe Chatbot",
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          // CHAT WINDOW
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final msg = messages[i];
                final isUser = msg["role"] == "user";

                return Align(
                  alignment:
                      isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isUser ? bubbleUser : bubbleBot,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      msg["text"]!,
                      style: TextStyle(
                          color: isUser ? Colors.white : Colors.black87,
                          fontSize: 14),
                    ),
                  ),
                );
              },
            ),
          ),

          // INPUT BAR
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                // MIC
                GestureDetector(
                  onTap: _isRecording ? stopRecording : startRecording,
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor:
                        _isRecording ? Colors.red : bubbleUser,
                    child: Icon(
                      _isRecording ? Icons.stop : Icons.mic,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // TTS Button
                GestureDetector(
                  onTap: () => toggleTts(_lastBot()),
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor:
                        _isSpeaking ? Colors.red : bubbleUser,
                    child: Icon(
                      _isSpeaking ? Icons.stop : Icons.volume_up,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // TEXT FIELD
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      controller: _textController,
                      onSubmitted: (_) => sendTextMessage(),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: "Ask something...",
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // SEND BUTTON
                GestureDetector(
                  onTap: sendTextMessage,
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: bubbleUser,
                    child: const Icon(Icons.send, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
