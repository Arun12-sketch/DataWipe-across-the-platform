// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// class AndroidWipeScreen extends StatefulWidget {
//   const AndroidWipeScreen({super.key});

//   @override
//   State<AndroidWipeScreen> createState() => _AndroidWipeScreenState();
// }

// class _AndroidWipeScreenState extends State<AndroidWipeScreen> {
//   static const MethodChannel wipeChannel =
//       MethodChannel("com.example.code_wipe/wipe");

//   String? selectedSafUri;
//   String? selectedSafName;

//   // Default selections
//   String selectedAlgo = "NIST";
//   String selectedDeviceType = "Select Disk";

//   bool isWiping = false;
//   int currentPass = 0;
//   int currentProgress = 0;
//   String wipingStatus = "";
//   int? wipeStartTime;

//   // ======================================================================
//   //  ALGORITHMS (NOW INCLUDING "CODEWIPE")
//   // ======================================================================

//   final algoMap = {
//     "NIST": "nist",
//     "Gutmann": "gutmann",
//     "DoD": "dod",
//     "Single Pass": "singlepass",
//     "CODEWIPE": "codewipe", // NEW
//   };

//   @override
//   void initState() {
//     super.initState();
//     wipeChannel.setMethodCallHandler(_callbackHandler);
//   }

//   // ======================================================================
//   //  CALLBACK FROM ANDROID
//   // ======================================================================

//   Future<dynamic> _callbackHandler(MethodCall call) async {
//     if (call.method == "onWipeProgress") {
//       final args = Map<String, dynamic>.from(call.arguments);

//       setState(() {
//         currentPass = args["pass"] ?? 0;
//         currentProgress = args["progress"] ?? 0;
//         wipingStatus = args["status"] ?? "";
//       });

//       if (wipingStatus == "completed_no_format") {
//         setState(() => isWiping = false);
//         _showCompletion(args);
//       }
//     }
//   }

//   void _showCompletion(Map args) {
//     int seconds =
//         ((DateTime.now().millisecondsSinceEpoch - (wipeStartTime ?? 0)) ~/ 1000);

//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Wipe Completed"),
//         content: Text(
//           "Folder wiped successfully!\n\n"
//           "Time Taken: $seconds sec\n"
//           "Recommended Partition: ${args['recommendedPartition']}\n"
//           "Recommended Filesystem: ${args['recommendedFilesystem']}\n",
//         ),
//         actions: [
//           // TextButton(
//           //     onPressed: () => Navigator.pop(context),
//           //     child: const Text("OK")),
//           TextButton(
//             child: const Text("Generate Certificate"),
//             onPressed: () {
//               Navigator.pop(context); // close dialog
//               Navigator.pushNamed(context, '/generate_certificate');
//             },
//           )

//         ],
//       ),
//     );
//   }

//   // ======================================================================
//   //  SAF PICKER
//   // ======================================================================

//   Future pickSafFolder() async {
//     final uri = await wipeChannel.invokeMethod("pickSafDirectory");
//     if (uri == null) return;

//     final name = await wipeChannel.invokeMethod(
//       "getDisplayNameForTree",
//       {"treeUri": uri},
//     );

//     setState(() {
//       selectedSafUri = uri;
//       selectedSafName = name;
//     });
//   }

//   // ======================================================================
//   //  VALIDATION BEFORE WIPE
//   // ======================================================================

//   void validateAndStart() {
//     if (selectedSafUri == null) {
//       _msg("Please select a folder.");
//       return;
//     }
//     if (!algoMap.containsKey(selectedAlgo)) {
//       _msg("Select an algorithm.");
//       return;
//     }
//     if (selectedDeviceType == "Select Disk") {
//       _msg("Select the device type.");
//       return;
//     }

//     _showConfirmDialog();
//   }

//   void _showConfirmDialog() {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Confirm Wipe"),
//         content: Text(
//           "Folder: $selectedSafName\n"
//           "Algorithm: $selectedAlgo\n"
//           "Device: $selectedDeviceType\n\n"
//           "⚠ This will permanently delete all data.\nProceed?",
//           style: const TextStyle(color: Colors.red),
//         ),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("Cancel")),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               startWipe();
//             },
//             child:
//                 const Text("Start", style: TextStyle(color: Colors.redAccent)),
//           ),
//         ],
//       ),
//     );
//   }

//   // ======================================================================
//   //  START WIPE
//   // ======================================================================

//   Future startWipe() async {
//     setState(() {
//       isWiping = true;
//       currentPass = 0;
//       currentProgress = 0;
//       wipingStatus = "Starting…";
//       wipeStartTime = DateTime.now().millisecondsSinceEpoch;
//     });

//     await wipeChannel.invokeMethod("startSafWipe", {
//       "treeUri": selectedSafUri,
//       "mode": algoMap[selectedAlgo], // CODEWIPE included here
//       "deviceType": selectedDeviceType,
//     });
//   }

//   void _msg(String txt) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(txt)));
//   }

//   // ======================================================================
//   //  UI BUILD
//   // ======================================================================

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F6F6),
//       appBar: buildTopAppBar(),
//       bottomNavigationBar: buildBottomNav(),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         child: Column(
//           children: [
//             buildCard(
//               title: "Device Name",
//               subtitle: selectedSafName ??
//                   "Tap to select a folder (HDD / SSD / USB / Mobile)",
//               onTap: pickSafFolder,
//             ),

//             const SizedBox(height: 16),

//             buildAlgorithmCard(),

//             const SizedBox(height: 16),

//             buildCard(
//               title: "Select Disk",
//               subtitle: selectedDeviceType,
//               onTap: openDiskSelector,
//             ),

//             const SizedBox(height: 25),

//             if (isWiping) buildProgressCard(),

//             const SizedBox(height: 25),

//             buildStartButton(),

//             const SizedBox(height: 40),
//           ],
//         ),
//       ),
//     );
//   }

//   // ======================================================================
//   //  UI COMPONENTS
//   // ======================================================================

//   AppBar buildTopAppBar() {
//     return AppBar(
//       backgroundColor: Colors.white,
//       elevation: 0.5,
//       titleSpacing: 0,
//       title: Row(
//         children: [
//           Image.asset("assets/images/1.png", height: 32),
//           const SizedBox(width: 6),
//           const Expanded(
//             child: Text(
//               "BharatWipe",
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 color: Colors.black,
//                 fontSize: 20,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//         ],
//       ),
//       // actions: const [
//       //   Icon(Icons.support_agent, color: Colors.black),
//       //   SizedBox(width: 14),
//       //   Icon(Icons.language, color: Colors.black),
//       //   SizedBox(width: 14),
//       //   Icon(Icons.power_settings_new, color: Colors.black),
//       //   SizedBox(width: 14),
//       // ],
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.support_agent, color: Colors.black),
//           onPressed: () {
//             Navigator.pushNamed(context, '/chatbot');
//           },
//         ),
//         const SizedBox(width: 14),

//         const Icon(Icons.language, color: Colors.black),
//         const SizedBox(width: 14),

//         const Icon(Icons.power_settings_new, color: Colors.black),
//         const SizedBox(width: 14),
//       ],

//     );
//   }

//   Widget buildCard({
//     required String title,
//     String? subtitle,
//     VoidCallback? onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(18),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                 Text(title,
//                     style: const TextStyle(
//                         fontSize: 16, fontWeight: FontWeight.w600)),
//                 const SizedBox(height: 6),
//                 Text(subtitle ?? "",
//                     style:
//                         const TextStyle(color: Colors.black54, fontSize: 13)),
//               ]),
//             ),
//             const Icon(Icons.arrow_forward_ios_rounded,
//                 color: Color(0xFF0D5A2A)),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildAlgorithmCard() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text("Select Algorithm",
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
//           const SizedBox(height: 14),
//           buildRadio("NIST"),
//           buildRadio("Gutmann"),
//           buildRadio("DoD"),
//           buildRadio("Single Pass"),
//           buildRadio("CODEWIPE"), // NEW OPTION
//         ],
//       ),
//     );
//   }

//   Widget buildRadio(String label) {
//     return InkWell(
//       onTap: () => setState(() => selectedAlgo = label),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 6),
//         child: Row(
//           children: [
//             Icon(
//               selectedAlgo == label
//                   ? Icons.radio_button_checked
//                   : Icons.radio_button_off,
//               color: const Color(0xFF0D5A2A),
//             ),
//             const SizedBox(width: 10),
//             Text(label, style: const TextStyle(fontSize: 15)),
//           ],
//         ),
//       ),
//     );
//   }

//   // Bottom sheet for selecting device type
//   void openDiskSelector() {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (_) => Container(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text("Choose Device Type",
//                 style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
//             const SizedBox(height: 20),
//             diskOption("Pendrive"),
//             diskOption("Memory Card"),
//             diskOption("External HDD"),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget diskOption(String name) {
//     return ListTile(
//       title: Text(name),
//       onTap: () {
//         Navigator.pop(context);
//         setState(() => selectedDeviceType = name);
//       },
//     );
//   }

//   Widget buildProgressCard() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Column(
//         children: [
//           const Text("Secure Wipe in Progress",
//               style: TextStyle(fontWeight: FontWeight.bold)),
//           const SizedBox(height: 10),
//           LinearProgressIndicator(value: currentProgress / 100),
//           const SizedBox(height: 10),
//           Text("Pass $currentPass — $currentProgress%"),
//           Text(wipingStatus),
//         ],
//       ),
//     );
//   }

//   Widget buildStartButton() {
//     return Center(
//       child: Container(
//         width: 240,
//         height: 52,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(40),
//           gradient: const LinearGradient(
//             colors: [Color(0xFF0D5A2A), Color(0xFF0C3A1C)],
//           ),
//         ),
//         child: ElevatedButton(
//           onPressed: isWiping ? null : validateAndStart,
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.transparent,
//             shadowColor: Colors.transparent,
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
//           ),
//           child: Text(
//             isWiping ? "WIPING..." : "START",
//             style: const TextStyle(fontSize: 18, color: Colors.white),
//           ),
//         ),
//       ),
//     );
//   }

//   // Bottom Navigation UI
//   // Widget buildBottomNav() {
//   //   return Container(
//   //     padding: const EdgeInsets.symmetric(vertical: 8),
//   //     decoration: const BoxDecoration(
//   //       color: Colors.white,
//   //       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//   //     ),
//   //     child: Row(
//   //       mainAxisAlignment: MainAxisAlignment.spaceAround,
//   //       children: [
//   //         navItem(Icons.dashboard, "Dashboard"),
//   //         navItem(Icons.delete_forever, "Wipe Data", isSelected: true),
//   //         navItem(Icons.card_membership, "Certificates"),
//   //         navItem(Icons.verified, "Verify"),
//   //       ],
//   //     ),
//   //   );
//   // }
//   Widget buildBottomNav() {
//   return Container(
//     padding: const EdgeInsets.symmetric(vertical: 8),
//     decoration: const BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//     ),
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceAround,
//       children: [
//         navItem(Icons.dashboard, "Dashboard", route: '/dashboard'),
//         navItem(Icons.delete_forever, "Wipe Data",
//             isSelected: true, route: '/wipe'),
//         navItem(Icons.card_membership, "Certificates",
//             route: '/certificates'),
//         navItem(Icons.verified, "Verify",
//             route: '/verify_certificate'),
//       ],
//     ),
//   );
// }


//   // Widget navItem(IconData icon, String label, {bool isSelected = false}) {
//   //   return Column(
//   //     mainAxisSize: MainAxisSize.min,
//   //     children: [
//   //       Icon(icon,
//   //           size: 26,
//   //           color: isSelected ? const Color(0xFF0D5A2A) : Colors.black54),
//   //       const SizedBox(height: 4),
//   //       Text(
//   //         label,
//   //         style: TextStyle(
//   //           fontSize: 12,
//   //           color: isSelected ? const Color(0xFF0D5A2A) : Colors.black54,
//   //           fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
//   //         ),
//   //       )
//   //     ],
//   //   );
//   // }
//   Widget navItem(
//   IconData icon,
//   String label, {
//   bool isSelected = false,
//   String? route,
// }) {
//   return InkWell(
//     onTap: () {
//       if (route != null && !isSelected) {
//         Navigator.pushReplacementNamed(context, route);
//       }
//     },
//     child: Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(icon,
//             size: 26,
//             color: isSelected ? const Color(0xFF0D5A2A) : Colors.black54),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 12,
//             color: isSelected ? const Color(0xFF0D5A2A) : Colors.black54,
//             fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
//           ),
//         ),
//       ],
//     ),
//   );
// }

// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import 'download_certificate_page.dart';

class AndroidWipeScreen extends StatefulWidget {
  const AndroidWipeScreen({super.key});

  @override
  State<AndroidWipeScreen> createState() => _AndroidWipeScreenState();
}

class _AndroidWipeScreenState extends State<AndroidWipeScreen> {
  static const MethodChannel wipeChannel =
      MethodChannel("com.example.code_wipe/wipe");

  String? selectedSafUri;
  String? selectedSafName;

  String selectedAlgo = "NIST";
  String selectedDeviceType = "Select Disk";

  bool isWiping = false;
  int currentPass = 0;
  int currentProgress = 0;
  String wipingStatus = "";
  int? wipeStartTime;

  final algoMap = {
    "NIST": "nist",
    "Gutmann": "gutmann",
    "DoD": "dod",
    "Single Pass": "singlepass",
    "CODEWIPE": "codewipe",
  };

  @override
  void initState() {
    super.initState();
    wipeChannel.setMethodCallHandler(_callbackHandler);
  }

  // ============================================================
  //   CALLBACK FROM ANDROID
  // ============================================================

  Future<dynamic> _callbackHandler(MethodCall call) async {
    if (call.method == "onWipeProgress") {
      final args = Map<String, dynamic>.from(call.arguments);

      setState(() {
        currentPass = args["pass"] ?? 0;
        currentProgress = args["progress"] ?? 0;
        wipingStatus = args["status"] ?? "";
      });

      if (wipingStatus == "completed_no_format") {
        setState(() => isWiping = false);
        _showCompletion(args);
      }
    }
  }

  // ============================================================
  //   SHOW COMPLETION POPUP  → GENERATE CERTIFICATE
  // ============================================================

  void _showCompletion(Map args) {
    int seconds =
        ((DateTime.now().millisecondsSinceEpoch - (wipeStartTime ?? 0)) ~/ 1000);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Wipe Completed"),
        content: Text(
          "Folder wiped successfully!\n\n"
          "Time Taken: $seconds sec\n"
          "Recommended Partition: ${args['recommendedPartition']}\n"
          "Recommended Filesystem: ${args['recommendedFilesystem']}\n",
        ),
        actions: [
          TextButton(
            child: const Text("Generate Certificate"),
            onPressed: () async {
              Navigator.pop(context);
              await _generateCertificateAndroid();
            },
          ),
        ],
      ),
    );
  }

  // ============================================================
  //   GENERATE CERTIFICATE API (ANDROID)
  // ============================================================

  Future<void> _generateCertificateAndroid() async {
    final deviceName = selectedSafName ?? "Unknown Folder";
    const username = "android";

    try {
      final url = Uri.parse("http://cerficate.bharatwipe.online/generate");

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "device": deviceName,
          "username": username,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final certId = data["certificate_id"];
        final imgPath = data["certificate_image"];
        final fullImgUrl = "http://cerficate.bharatwipe.online/certificate/$certId";

        if (!mounted) return;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DownloadCertificatePage(
              certificateId: certId,
              certificateImageUrl: fullImgUrl,
            ),
          ),
        );
      } else {
        _msg("Failed to generate certificate");
      }
    } catch (e) {
      _msg("Error generating certificate: $e");
    }
  }

  // ============================================================
  //   SAF PICKER
  // ============================================================

  Future pickSafFolder() async {
    final uri = await wipeChannel.invokeMethod("pickSafDirectory");
    if (uri == null) return;

    final name = await wipeChannel.invokeMethod(
      "getDisplayNameForTree",
      {"treeUri": uri},
    );

    setState(() {
      selectedSafUri = uri;
      selectedSafName = name;
    });
  }

  // ============================================================
  //   VALIDATION + CONFIRMATION
  // ============================================================

  void validateAndStart() {
    if (selectedSafUri == null) {
      _msg("Please select a folder.");
      return;
    }
    if (!algoMap.containsKey(selectedAlgo)) {
      _msg("Select an algorithm.");
      return;
    }
    if (selectedDeviceType == "Select Disk") {
      _msg("Select the device type.");
      return;
    }

    _showConfirmDialog();
  }

  void _showConfirmDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Wipe"),
        content: Text(
          "Folder: $selectedSafName\n"
          "Algorithm: $selectedAlgo\n"
          "Device: $selectedDeviceType\n\n"
          "⚠ This will permanently delete all data.\nProceed?",
          style: const TextStyle(color: Colors.red),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              startWipe();
            },
            child:
                const Text("Start", style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  // ============================================================
  //   START WIPE PROCESS
  // ============================================================

  Future startWipe() async {
    setState(() {
      isWiping = true;
      currentPass = 0;
      currentProgress = 0;
      wipingStatus = "Starting…";
      wipeStartTime = DateTime.now().millisecondsSinceEpoch;
    });

    await wipeChannel.invokeMethod("startSafWipe", {
      "treeUri": selectedSafUri,
      "mode": algoMap[selectedAlgo],
      "deviceType": selectedDeviceType,
    });
  }

  void _msg(String txt) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(txt)));
  }

  // ============================================================
  //   UI BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: buildTopAppBar(),
      bottomNavigationBar: buildBottomNav(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          children: [
            buildCard(
              title: "Device Name",
              subtitle: selectedSafName ??
                  "Tap to select a folder (HDD / SSD / USB / Mobile)",
              onTap: pickSafFolder,
            ),

            const SizedBox(height: 16),

            buildAlgorithmCard(),

            const SizedBox(height: 16),

            buildCard(
              title: "Select Disk",
              subtitle: selectedDeviceType,
              onTap: openDiskSelector,
            ),

            const SizedBox(height: 25),

            if (isWiping) buildProgressCard(),

            const SizedBox(height: 25),

            buildStartButton(),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ============================================================
  //   UI COMPONENTS
  // ============================================================

  // AppBar buildTopAppBar() {
  //   return AppBar(
  //     backgroundColor: Colors.white,
  //     elevation: 0.5,
  //     titleSpacing: 0,
  //     title: Row(
  //       children: [
  //         Image.asset("assets/images/1.png", height: 32),
  //         const SizedBox(width: 6),
  //         const Text(
  //           "BharatWipe",
  //           style: TextStyle(
  //               color: Colors.black,
  //               fontSize: 20,
  //               fontWeight: FontWeight.w600),
  //         ),
  //       ],
  //     ),
  //     Row(
  //         children: const [
  //         Icon(Icons.support_agent, color: Colors.black87),
  //         SizedBox(width: 16),
  //         Icon(Icons.language, color: Colors.black87),
  //         SizedBox(width: 16),
  //         Icon(Icons.power_settings_new,
  //         color: Colors.green, size: 28),
  //         ],
  //       );
  // }
AppBar buildTopAppBar() {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0.5,
    titleSpacing: 0,
    title: Row(
      children: [
        Image.asset("assets/images/1.png", height: 32),
        const SizedBox(width: 6),
        // const Text(
        //   "BharatWipe",
        //   style: TextStyle(
        //       color: Colors.black,
        //       fontSize: 20,
        //       fontWeight: FontWeight.w600),
        // ),
      ],
    ),

    // ✔️ The actions MUST be inside AppBar.actions:
    actions:  [
      IconButton(
        icon: const Icon(Icons.support_agent, color: Colors.black),
        onPressed: () {
          Navigator.pushNamed(context, '/chatbot');
        },
      ),
      Icon(Icons.language, color: Colors.black87),
      SizedBox(width: 16),
      Icon(Icons.power_settings_new, color: Colors.green, size: 28),
      SizedBox(width: 12),
    ],
  );
}


  Widget buildCard({
    required String title,
    String? subtitle,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Text(subtitle ?? "",
                    style:
                        const TextStyle(color: Colors.black54, fontSize: 13)),
              ]),
            ),
            const Icon(Icons.arrow_forward_ios_rounded,
                color: Color(0xFF0D5A2A)),
          ],
        ),
      ),
    );
  }

  Widget buildAlgorithmCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Select Algorithm",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 14),
          buildRadio("NIST"),
          buildRadio("Gutmann"),
          buildRadio("DoD"),
          buildRadio("Single Pass"),
          buildRadio("CODEWIPE"),
        ],
      ),
    );
  }

  Widget buildRadio(String label) {
    return InkWell(
      onTap: () => setState(() => selectedAlgo = label),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Icon(
              selectedAlgo == label
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: const Color(0xFF0D5A2A),
            ),
            const SizedBox(width: 10),
            Text(label, style: const TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }

  void openDiskSelector() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Choose Device Type",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            const SizedBox(height: 20),
            diskOption("Pendrive"),
            diskOption("Memory Card"),
            diskOption("External HDD"),
          ],
        ),
      ),
    );
  }

  // Widget diskOption(String name) {
  //   return ListTile(
  //     title: Text(name),
  //     onTap: () {
  //       Navigator.pop(context);
  //       setState(() => selectedDeviceType = name);
  //     },
  //   );
  // }
  Widget diskOption(String name) {
  return ListTile(
    title: Text(name),
    onTap: () {
      Navigator.pop(context);

      setState(() {
        selectedDeviceType = name;

        // ⭐ AUTO SELECT ALGORITHM BASED ON DEVICE TYPE
        if (name == "Pendrive") {
          selectedAlgo = "Single Pass";
        } else if (name == "Memory Card") {
          selectedAlgo = "NIST";
        } else if (name == "External HDD") {
          selectedAlgo = "DoD";
        } else if (name == "SSD") {
          selectedAlgo = "CODEWIPE";   // optional, but best for SSD
        }
      });
    },
  );
}


  Widget buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Text("Secure Wipe in Progress",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          LinearProgressIndicator(value: currentProgress / 100),
          const SizedBox(height: 10),
          Text("Pass $currentPass — $currentProgress%"),
          Text(wipingStatus),
        ],
      ),
    );
  }

  Widget buildStartButton() {
    return Center(
      child: Container(
        width: 240,
        height: 52,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          gradient: const LinearGradient(
            colors: [Color(0xFF0D5A2A), Color(0xFF0C3A1C)],
          ),
        ),
        child: ElevatedButton(
          onPressed: isWiping ? null : validateAndStart,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
          ),
          child: Text(
            isWiping ? "WIPING..." : "START",
            style: const TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }

  // ============================================================
  //   BOTTOM NAV BAR
  // ============================================================

  Widget buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          navItem(Icons.dashboard, "Dashboard", route: '/dashboard'),
          navItem(Icons.delete_forever, "Wipe Data",
              isSelected: true, route: '/wipe'),
          navItem(Icons.card_membership, "Certificates",
              route: '/certificates'),
          navItem(Icons.verified, "Verify", route: '/verify'),
        ],
      ),
    );
  }

  Widget navItem(
    IconData icon,
    String label, {
    bool isSelected = false,
    String? route,
  }) {
    return InkWell(
      onTap: () {
        if (route != null && !isSelected) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
              size: 26,
              color:
                  isSelected ? const Color(0xFF0D5A2A) : Colors.black54),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected
                  ? const Color(0xFF0D5A2A)
                  : Colors.black54,
              fontWeight:
                  isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
