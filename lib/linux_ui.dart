// // linux_ui.dart
// // linux_ui.dart
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: MyAppLinux(),
//   ));
// }

// class MyAppLinux extends StatefulWidget {
//   const MyAppLinux({Key? key}) : super(key: key);

//   @override
//   State<MyAppLinux> createState() => _MyAppLinuxState();
// }

// class _MyAppLinuxState extends State<MyAppLinux> {
//   static const MethodChannel _channel =
//       MethodChannel('com.yourdomain.deviceinfo');

//   // State variables
//   String selectedAlgo = "NIST";
//   String selectedDeviceType = "Select Device Type";
//   String? selectedDisk;

//   List<String> diskInfoList = [];

//   bool isWiping = false;
//   bool wasWiping = false; // to detect transition (used for showing dialog once)

//   int currentPass = 0;
//   int currentProgress = 0;
//   String wipingStatus = "";

//   final supportedMethods = {
//     "NIST": "nist",
//     "Gutmann": "gutmann",
//     "DoD": "dod",
//     "Single Pass": "singlepass",
//     "CODEWIPE": "codewipe",
//   };

//   // Final pass numbers as per backend (Option A)
//   final Map<String, int> finalPass = {
//     "NIST": 6,
//     "DoD": 6,
//     "Gutmann": 13,
//     "Single Pass": 22,
//     "CODEWIPE": 34,
//   };

//   @override
//   void initState() {
//     super.initState();
//     fetchDiskInfo();

//     // Listen for progress updates from backend
//     _channel.setMethodCallHandler((call) async {
//       if (call.method == "onWipeProgress") {
//         final args = Map<String, dynamic>.from(call.arguments as Map);

//         // preserve previous wiping state to detect transitions
//         final previouslyWiping = isWiping;

//         // parse values robustly (backend may send ints or strings)
//         int backendPass = 0;
//         int backendProgress = 0;
//         String status = "";

//         // parse pass
//         try {
//           final rawPass = args["pass"];
//           if (rawPass is int) backendPass = rawPass;
//           else if (rawPass is String) backendPass = int.tryParse(rawPass) ?? 0;
//           else backendPass = 0;
//         } catch (_) {
//           backendPass = 0;
//         }

//         // parse progress
//         try {
//           final rawProgress = args["progress"];
//           if (rawProgress is int) backendProgress = rawProgress;
//           else if (rawProgress is String) backendProgress = int.tryParse(rawProgress) ?? 0;
//           else backendProgress = 0;
//         } catch (_) {
//           backendProgress = 0;
//         }

//         // parse status
//         try {
//           status = (args["status"]?.toString() ?? "");
//         } catch (_) {
//           status = "";
//         }

//         backendProgress = backendProgress.clamp(0, 100);

//         // Determine completion: ONLY when backendPass equals finalPass[selectedAlgo] AND progress == 100
//         bool isFinalCompletion = false;
//         final int? expectedFinal = finalPass[selectedAlgo];
//         if (expectedFinal != null) {
//           isFinalCompletion = (backendPass == expectedFinal && backendProgress == 100);
//         }

//         setState(() {
//           // track wasWiping (previous state) for the dialog condition
//           wasWiping = previouslyWiping;

//           // Update pass/progress/status (like old smooth logic)
//           if (backendProgress >= 100) {
//             currentProgress = 100;
//             currentPass = backendPass;
//           } else {
//             currentPass = backendPass;
//             currentProgress = backendProgress;
//           }

//           wipingStatus = status;

//           // Only mark wiping finished when we detect final completion
//           if (isFinalCompletion) {
//             isWiping = false;
//           } else {
//             // Keep existing isWiping true if it already was true.
//             // Do not set isWiping true from progress messages alone (prevents false starts).
//             isWiping = previouslyWiping ? true : isWiping;
//           }
//         });

//         // Show completion dialog only once when we transitioned from wiping -> finished at final pass
//         if (previouslyWiping && isFinalCompletion) {
//           Future.delayed(const Duration(milliseconds: 300), () {
//             if (mounted) {
//               // showDialog(
//               //   context: context,
//               //   builder: (_) => AlertDialog(
//               //     title: const Text("Wipe Completed"),
//               //     content: const Text(
//               //       "Your disk has been securely wiped and reformatted (NTFS/FAT32).",
//               //       style: TextStyle(fontSize: 16),
//               //     ),
//               //     actions: [
//               //       TextButton(
//               //         onPressed: () => Navigator.pop(context),
//               //         child: const Text("OK"),
//               //       )
//               //     ],
//               //   ),
//               // );
//               showDialog(
//                 context: context,
//                 builder: (_) => AlertDialog(
//                   title: const Text("Wipe Completed"),
//                   content: const Text(
//                     "Your disk has been securely wiped and reformatted.",
//                     style: TextStyle(fontSize: 16),
//                   ),
//                   actions: [
//                     TextButton(
//                       child: const Text("Generate Certificate"),
//                       onPressed: () {
//                         Navigator.pop(context); // close dialog
//                         Navigator.pushNamed(context, '/generate_certificate');
//                       },
//                     ),
//                   ],
//                 ),
//               );

//             }
//           });
//         }
//       }
//     });
//   }

//   // Fetch connected disks via MethodChannel
//   Future<void> fetchDiskInfo() async {
//     try {
//       final result = await _channel.invokeMethod("getDiskInfo");
//       setState(() {
//         diskInfoList = List<String>.from(result);
//         selectedDisk = diskInfoList.isNotEmpty ? diskInfoList[0] : null;
//       });
//     } catch (e) {
//       setState(() {
//         diskInfoList = ["Failed to load disks"];
//         selectedDisk = diskInfoList[0];
//       });
//     }
//   }

//   // Format disk string to nice display "SanDisk  14.3 GB"
//   String formatDisk(String disk) {
//     String model = "Unknown";
//     String size = "0 GB";

//     for (var p in disk.split(" ")) {
//       if (p.startsWith("MODEL=")) model = p.substring(6);
//       if (p.startsWith("SIZE=")) size = p.substring(5);
//     }

//     return "$model   $size";
//   }

//   // Show simple snackbar
//   void showSnack(String msg) {
//     if (!mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(msg), backgroundColor: Colors.red),
//     );
//   }

//   // Start wipe (shows warning then invokes backend)
//   Future<void> startWipe() async {
//     if (selectedDisk == null) {
//       showSnack("Please select a disk");
//       return;
//     }

//     if (!supportedMethods.containsKey(selectedAlgo)) {
//       showSnack("Please select a valid algorithm");
//       return;
//     }

//     if (selectedDeviceType == "Select Device Type") {
//       showSnack("Please select a device type");
//       return;
//     }

//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Row(
//           children: const [
//             Icon(Icons.warning, color: Colors.red),
//             SizedBox(width: 10),
//             Text("WARNING"),
//           ],
//         ),
//         content: Text(
//           "This will permanently erase all data!\n\n"
//           "Algorithm: $selectedAlgo\n"
//           "Disk: ${formatDisk(selectedDisk!)}\n"
//           "Device Type: $selectedDeviceType\n\n"
//           "Proceed?",
//         ),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               beginSecureWipe();
//             },
//             child: const Text("START WIPE", style: TextStyle(color: Colors.red)),
//           ),
//         ],
//       ),
//     );
//   }

//   // Begin secure wipe and call backend
//   Future<void> beginSecureWipe() async {
//     setState(() {
//       isWiping = true;
//       wasWiping = true;
//       currentPass = 0;
//       currentProgress = 0;
//       wipingStatus = "Starting wipe...";
//     });

//     try {
//       final disk = selectedDisk!;
//       // backend expects device path like /dev/sda
//       final deviceBasename = disk.split("NAME=")[1].split(" ")[0];
//       final devicePath = "/dev/$deviceBasename";
//       final mode = supportedMethods[selectedAlgo]!;

//       await _channel.invokeMethod("completelyWipeDisk", {
//         "devicePath": devicePath,
//         "mode": mode,
//         "deviceType": selectedDeviceType,
//       });
//     } catch (e) {
//       setState(() {
//         isWiping = false;
//         wasWiping = false;
//       });
//       showSnack("ERROR: $e");
//     }
//   }

//   // ---------- UI widgets ----------

//   Widget wipeProgressBox() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       margin: const EdgeInsets.only(bottom: 20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: const Color(0xFF0D5A2A), width: 2),
//         boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, 4))],
//       ),
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         Text("Wiping in Progress",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF0D5A2A))),
//         const SizedBox(height: 15),
//         ClipRRect(
//           borderRadius: BorderRadius.circular(10),
//           child: LinearProgressIndicator(
//             value: currentProgress / 100,
//             minHeight: 10,
//             backgroundColor: Colors.grey.shade300,
//             valueColor: AlwaysStoppedAnimation(const Color(0xFF0D5A2A)),
//           ),
//         ),
//         const SizedBox(height: 12),
//         Text("Pass $currentPass • $currentProgress%",
//             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
//         const SizedBox(height: 4),
//         Text(wipingStatus, style: const TextStyle(fontSize: 13, color: Colors.black54)),
//       ]),
//     );
//   }

//   Widget buildSelectDiskCard() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
//       child: Row(children: [
//         Expanded(
//           child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//             const Text("Select Disk", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 6),
//             Text(selectedDisk != null ? formatDisk(selectedDisk!) : "No Disk Found", style: const TextStyle(fontSize: 14, color: Colors.black54)),
//           ]),
//         ),
//         InkWell(onTap: showDiskBottomSheet, child: const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF0D5A2A))),
//       ]),
//     );
//   }

//   void showDiskBottomSheet() {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       builder: (_) => Container(
//         padding: const EdgeInsets.all(20),
//         child: Column(mainAxisSize: MainAxisSize.min, children: [
//           ...diskInfoList.map((disk) => ListTile(
//                 title: Text(formatDisk(disk)),
//                 onTap: () {
//                   selectedDisk = disk;
//                   setState(() {});
//                   Navigator.pop(context);
//                 },
//               ))
//         ]),
//       ),
//     );
//   }

//   Widget buildAlgoRadio(String text) {
//     return InkWell(
//       onTap: () => setState(() => selectedAlgo = text),
//       child: Row(children: [
//         Icon(selectedAlgo == text ? Icons.radio_button_checked : Icons.radio_button_off, color: const Color(0xFF0D5A2A)),
//         const SizedBox(width: 10),
//         Text(text),
//       ]),
//     );
//   }

//   Widget buildDeviceTypeCard() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
//       child: Row(children: [
//         Expanded(
//           child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//             const Text("Device Type", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 6),
//             Text(selectedDeviceType, style: const TextStyle(fontSize: 14, color: Colors.black54)),
//           ]),
//         ),
//         InkWell(onTap: showDeviceTypeBottomSheet, child: const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF0D5A2A))),
//       ]),
//     );
//   }

//   void showDeviceTypeBottomSheet() {
//     const List<String> items = ["Select Device Type", "Pendrive", "Memory Card", "External HDD"];

//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//       builder: (_) => Container(
//         padding: const EdgeInsets.all(20),
//         child: Column(mainAxisSize: MainAxisSize.min, children: [
//           ...items.map((type) => ListTile(
//                 title: Text(type),
//                 onTap: () {
//                   selectedDeviceType = type;
//                   setState(() {});
//                   Navigator.pop(context);
//                 },
//               ))
//         ]),
//       ),
//     );
//   }

//   // ---------- Build ----------
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F6F6),
//       bottomNavigationBar: buildBottomNav(),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0.5,
//         titleSpacing: 0,
//         title: Row(children: [
//           // replace with your logo asset
//           Image.asset("assets/images/1.png", height: 32),
//           const SizedBox(width: 6),
//           const Text("BharatWipe Linux", style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w600)),
//         ]),
//         actions:  [
//           IconButton(
//             icon: const Icon(Icons.support_agent, color: Colors.black),
//             onPressed: () {
//               Navigator.pushNamed(context, '/chatbot');
//             },
//           ),
//           Icon(Icons.language, color: Colors.black),
//           SizedBox(width: 14),
//           Icon(Icons.power_settings_new, color: Colors.black),
//           SizedBox(width: 14),
//       ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(children: [
//           if (isWiping) wipeProgressBox(),
//           buildSelectDiskCard(),
//           const SizedBox(height: 16),
//           Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
//             child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//               const Text("Select Algorithm", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//               const SizedBox(height: 16),
//               buildAlgoRadio("NIST"),
//               buildAlgoRadio("DoD"),
//               buildAlgoRadio("Gutmann"),
//               buildAlgoRadio("Single Pass"),
//               buildAlgoRadio("CODEWIPE"), // <-- visible option
//             ]),
//           ),
//           const SizedBox(height: 16),
//           buildDeviceTypeCard(),
//           const SizedBox(height: 30),
//           Container(
//             width: 230,
//             height: 50,
//             decoration: BoxDecoration(borderRadius: BorderRadius.circular(40), gradient: const LinearGradient(colors: [Color(0xFF0D5A2A), Color(0xFF0C3A1C)])),
//             child: ElevatedButton(
//               onPressed: isWiping ? null : startWipe,
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40))),
//               child: const Text("Start", style: TextStyle(color: Colors.white, fontSize: 18)),
//             ),
//           ),
//           const SizedBox(height: 40),
//         ]),
//       ),
//     );
//   }

//   // Widget buildBottomNav() {
//   //   return Container(
//   //     padding: const EdgeInsets.symmetric(vertical: 8),
//   //     decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
//   //     child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
//   //       navItem(Icons.dashboard, "Dashboard"),
//   //       navItem(Icons.delete_forever, "Wipe Data", selected: true),
//   //       navItem(Icons.card_membership, "Certificates"),
//   //       navItem(Icons.verified, "Verify"),
//   //     ]),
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
//         navItem(Icons.delete_forever, "Wipe Data", selected: true),
//         navItem(Icons.card_membership, "Certificates", route: '/certificates'),
//         navItem(Icons.verified, "Verify", route: '/verify_certificate'),
//       ],
//     ),
//   );
// }


//   // Widget navItem(IconData icon, String label, {bool selected = false}) {
//   //   return Column(mainAxisSize: MainAxisSize.min, children: [
//   //     Icon(icon, size: 26, color: selected ? const Color(0xFF0D5A2A) : Colors.black54),
//   //     const SizedBox(height: 4),
//   //     Text(label, style: TextStyle(fontSize: 12, color: selected ? const Color(0xFF0D5A2A) : Colors.black54, fontWeight: selected ? FontWeight.w600 : FontWeight.normal)),
//   //   ]);
//   // }
//   Widget navItem(IconData icon, String label, 
//     {bool selected = false, String? route}) {
//   return InkWell(
//     onTap: () {
//       if (route != null && !selected) {
//         Navigator.pushReplacementNamed(context, route);
//       }
//     },
//     child: Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(
//           icon,
//           size: 26,
//           color: selected ? const Color(0xFF0D5A2A) : Colors.black54,
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 12,
//             color:
//                 selected ? const Color(0xFF0D5A2A) : Colors.black54,
//             fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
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

class MyAppLinux extends StatefulWidget {
  const MyAppLinux({Key? key}) : super(key: key);

  @override
  State<MyAppLinux> createState() => _MyAppLinuxState();
}

class _MyAppLinuxState extends State<MyAppLinux> {
  static const MethodChannel _channel =
      MethodChannel('com.yourdomain.deviceinfo');

  String selectedAlgo = "NIST";
  String selectedDeviceType = "Select Device Type";
  String? selectedDisk;

  List<String> diskInfoList = [];

  bool isWiping = false;
  bool wasWiping = false;

  int currentPass = 0;
  int currentProgress = 0;
  String wipingStatus = "";

  final supportedMethods = {
    "NIST": "nist",
    "Gutmann": "gutmann",
    "DoD": "dod",
    "Single Pass": "singlepass",
    "CODEWIPE": "codewipe",
  };

  final Map<String, int> finalPass = {
    "NIST": 6,
    "DoD": 6,
    "Gutmann": 13,
    "Single Pass": 22,
    "CODEWIPE": 34,
  };

  @override
  void initState() {
    super.initState();
    fetchDiskInfo();

    _channel.setMethodCallHandler((call) async {
      if (call.method == "onWipeProgress") {
        final args = Map<String, dynamic>.from(call.arguments as Map);
        final previouslyWiping = isWiping;

        int backendPass = int.tryParse(args["pass"].toString()) ?? 0;
        int backendProgress = int.tryParse(args["progress"].toString()) ?? 0;
        String status = args["status"]?.toString() ?? "";

        backendProgress = backendProgress.clamp(0, 100);

        bool isFinalCompletion = false;
        final expectedFinal = finalPass[selectedAlgo];
        if (expectedFinal != null) {
          isFinalCompletion =
              (backendPass == expectedFinal && backendProgress == 100);
        }

        setState(() {
          wasWiping = previouslyWiping;
          currentPass = backendPass;
          currentProgress = backendProgress;
          wipingStatus = status;
          isWiping = isFinalCompletion ? false : previouslyWiping;
        });

        if (previouslyWiping && isFinalCompletion) {
          Future.delayed(const Duration(milliseconds: 200), () {
            if (!mounted) return;

            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: const Text("Wipe Completed"),
                content: const Text(
                  "Your disk has been securely wiped.\nDo you want a certificate?",
                  style: TextStyle(fontSize: 16),
                ),
                actions: [
                  TextButton(
                    child: const Text("Generate Certificate"),
                    onPressed: () {
                      Navigator.pop(context);
                      _generateCertificate();
                    },
                  ),
                ],
              ),
            );
          });
        }
      }
    });
  }

  // ============================
  // CERTIFICATE API CALL
  // ============================

  Future<void> _generateCertificate() async {
    final disk = selectedDisk;
    if (disk == null) {
      showSnack("Disk not selected");
      return;
    }

    final deviceName = formatDisk(disk);
    const username = "linux";

    try {
      final url = Uri.parse("http://cerficate.bharatwipe.online/generate");

      debugPrint("Calling Certificate API...");
      debugPrint("Device: $deviceName | User: $username");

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
        final imgUrl ="http://cerficate.bharatwipe.online/certificate/$certId";


        debugPrint("Certificate ID: $certId");
        debugPrint("Certificate Image: $imgUrl");

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DownloadCertificatePage(
              certificateId: certId,
              certificateImageUrl: imgUrl,
            ),
          ),
        );
      } else {
        debugPrint("Certificate API Failed: ${response.body}");
        showSnack("Failed to generate certificate");
      }
    } catch (e) {
      debugPrint("ERROR: $e");
      showSnack("Error generating certificate");
    }
  }

  // ============================
  // DISK FETCH
  // ============================

  Future<void> fetchDiskInfo() async {
    try {
      final result = await _channel.invokeMethod("getDiskInfo");
      setState(() {
        diskInfoList = List<String>.from(result);
        selectedDisk = diskInfoList.isNotEmpty ? diskInfoList[0] : null;
      });
    } catch (e) {
      setState(() {
        diskInfoList = ["Failed to load disks"];
        selectedDisk = diskInfoList[0];
      });
    }
  }

  String formatDisk(String disk) {
    String model = "Unknown";
    String size = "0GB";

    for (var p in disk.split(" ")) {
      if (p.startsWith("MODEL=")) model = p.substring(6);
      if (p.startsWith("SIZE=")) size = p.substring(5);
    }
    return "$model $size";
  }

  void showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  // ============================
  // WIPE START LOGIC
  // ============================

  Future<void> startWipe() async {
    if (selectedDisk == null) {
      showSnack("Select a disk first");
      return;
    }

    if (!supportedMethods.containsKey(selectedAlgo)) {
      showSnack("Invalid algorithm");
      return;
    }

    if (selectedDeviceType == "Select Device Type") {
      showSnack("Please select device type");
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Row(
          children: const [
            Icon(Icons.warning, color: Colors.red),
            SizedBox(width: 10),
            Text("WARNING"),
          ],
        ),
        content: Text(
          "This will permanently erase all data.\n\n"
          "Disk: ${formatDisk(selectedDisk!)}\n"
          "Algo: $selectedAlgo\n"
          "Device: $selectedDeviceType\n\nProceed?",
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              beginSecureWipe();
            },
            child: const Text("START WIPE",
                style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> beginSecureWipe() async {
    setState(() {
      isWiping = true;
      wasWiping = true;
      currentPass = 0;
      currentProgress = 0;
      wipingStatus = "Starting wipe...";
    });

    try {
      final disk = selectedDisk!;
      final basename = disk.split("NAME=")[1].split(" ")[0];
      final devicePath = "/dev/$basename";
      final mode = supportedMethods[selectedAlgo]!;

      await _channel.invokeMethod("completelyWipeDisk", {
        "devicePath": devicePath,
        "mode": mode,
        "deviceType": selectedDeviceType,
      });
    } catch (e) {
      showSnack("ERROR: $e");
      setState(() {
        isWiping = false;
        wasWiping = false;
      });
    }
  }
  
// Future<void> beginSecureWipe() async {
//   // ✅ TEST MODE — FAST WIPE SIMULATION
//   setState(() {
//     isWiping = true;
//     wasWiping = true;
//     currentPass = 0;
//     currentProgress = 0;
//     wipingStatus = "Starting wipe (TEST MODE)…";
//   });

//   final int totalPasses = finalPass[selectedAlgo] ?? 5;

//   for (int p = 1; p <= totalPasses; p++) {
//     for (int i = 0; i <= 100; i += 20) {
//       await Future.delayed(const Duration(milliseconds: 80));

//       setState(() {
//         currentPass = p;
//         currentProgress = i;
//         wipingStatus = "Wiping pass $p of $totalPasses (Test Mode)";
//       });
//     }
//   }

//   setState(() {
//     isWiping = false;
//     wipingStatus = "Test wipe completed";
//   });

//   // ✅ Show completion dialog
//   Future.delayed(const Duration(milliseconds: 300), () {
//     if (!mounted) return;

//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Wipe Completed (TEST MODE)"),
//         content: const Text(
//           "Fake wipe completed instantly.\nDo you want to generate a certificate?",
//           style: TextStyle(fontSize: 16),
//         ),
//         actions: [
//           TextButton(
//             child: const Text("Generate Certificate"),
//             onPressed: () {
//               Navigator.pop(context);
//               _generateCertificate();
//             },
//           ),
//         ],
//       ),
//     );
//   });
// }

  // ============================
  // UI COMPONENTS
  // ============================

  Widget wipeProgressBox() {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF0D5A2A), width: 2),
        boxShadow: [
          BoxShadow(
              color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text("Wiping in Progress",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D5A2A))),
        const SizedBox(height: 15),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: currentProgress / 100,
            minHeight: 10,
            backgroundColor: Colors.grey.shade300,
            valueColor:
                const AlwaysStoppedAnimation(Color(0xFF0D5A2A)),
          ),
        ),
        const SizedBox(height: 12),
        Text("Pass $currentPass • $currentProgress%",
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(wipingStatus,
            style: const TextStyle(fontSize: 13, color: Colors.black54)),
      ]),
    );
  }

  Widget buildSelectDiskCard() => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(18)),
        child: Row(children: [
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Select Disk",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text(
                      selectedDisk != null
                          ? formatDisk(selectedDisk!)
                          : "No Disk Found",
                      style: const TextStyle(
                          fontSize: 14, color: Colors.black54)),
                ]),
          ),
          InkWell(
              onTap: showDiskBottomSheet,
              child: const Icon(Icons.arrow_forward_ios_rounded,
                  color: Color(0xFF0D5A2A))),
        ]),
      );

  void showDiskBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ...diskInfoList.map((disk) => ListTile(
                title: Text(formatDisk(disk)),
                onTap: () {
                  setState(() => selectedDisk = disk);
                  Navigator.pop(context);
                },
              ))
        ]),
      ),
    );
  }

  Widget buildAlgoRadio(String text) => InkWell(
        onTap: () => setState(() => selectedAlgo = text),
        child: Row(children: [
          Icon(
              selectedAlgo == text
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: const Color(0xFF0D5A2A)),
          const SizedBox(width: 10),
          Text(text),
        ]),
      );

  Widget buildDeviceTypeCard() => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(18)),
        child: Row(children: [
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Device Type",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text(selectedDeviceType,
                      style: const TextStyle(
                          fontSize: 14, color: Colors.black54)),
                ]),
          ),
          InkWell(
              onTap: showDeviceTypeBottomSheet,
              child: const Icon(Icons.arrow_forward_ios_rounded,
                  color: Color(0xFF0D5A2A))),
        ]),
      );

  void showDeviceTypeBottomSheet() {
    const items = ["Select Device Type", "Pendrive", "Memory Card", "External HDD"];

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ...items.map((type) => ListTile(
                title: Text(type),
                // onTap: () {
                //   setState(() => selectedDeviceType = type);
                //   Navigator.pop(context);
                // },
                onTap: () {
                  setState(() {
                    selectedDeviceType = type;

                    // 🔥 AUTO-SELECT ALGORITHM BASED ON DEVICE TYPE
                    if (type == "Pendrive") {
                      selectedAlgo = "Gutmann";   // fastest for USB devices
                    } else if (type == "Memory Card") {
                      selectedAlgo = "Single Pass";   // safe + fast for SD cards
                    } else if (type == "External HDD") {
                      selectedAlgo = "NIST";          // recommended for HDD wiping
                    }
                    // User can still manually change afterward
                  });

                  Navigator.pop(context);
                },

              ))
        ]),
      ),
    );
  }

  // ============================
  // MAIN UI BUILD
  // ============================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      bottomNavigationBar: buildBottomNav(),
      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   elevation: 0.5,
      //   titleSpacing: 0,
      //   title: Row(children: [
      //     Image.asset("assets/images/1.png", height: 32),
      //     const SizedBox(width: 6),
      //     const Text("BharatWipe Linux",
      //         style: TextStyle(
      //             color: Colors.black,
      //             fontSize: 20,
      //             fontWeight: FontWeight.w600)),
      //   ]),
      // ),
      appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.5,
          titleSpacing: 0,
          title: Row(children: [
            Image.asset("assets/images/1.png", height: 32),
            const SizedBox(width: 6),
            const Text(
              "BharatWipe Linux",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ]),
          actions: [
            IconButton(
              icon: const Icon(Icons.support_agent, color: Colors.black),
              onPressed: () {
                Navigator.pushNamed(context, '/chatbot');
              },
            ),
            const Icon(Icons.language, color: Colors.black),
            const SizedBox(width: 14),
            const Icon(Icons.power_settings_new, color: Colors.black),
            const SizedBox(width: 14),
          ],
        ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          if (isWiping) wipeProgressBox(),
          buildSelectDiskCard(),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text("Select Algorithm",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              buildAlgoRadio("NIST"),
              buildAlgoRadio("DoD"),
              buildAlgoRadio("Gutmann"),
              buildAlgoRadio("Single Pass"),
              buildAlgoRadio("CODEWIPE"),
            ]),
          ),
          const SizedBox(height: 16),
          buildDeviceTypeCard(),
          const SizedBox(height: 30),
          Container(
            width: 230,
            height: 50,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                gradient: const LinearGradient(
                    colors: [Color(0xFF0D5A2A), Color(0xFF0C3A1C)])),
            child: ElevatedButton(
              onPressed: isWiping ? null : startWipe,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40))),
              child: const Text("Start",
                  style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ),
          const SizedBox(height: 40),
        ]),
      ),
    );
  }

  // ============================
  // BOTTOM NAV BAR
  // ============================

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
          navItem(Icons.delete_forever, "Wipe Data", selected: true),
          navItem(Icons.card_membership, "Certificates",
              route: '/certificates'),
          navItem(Icons.verified, "Verify",
              route: '/verify'),
        ],
      ),
    );
  }

  Widget navItem(IconData icon, String label,
      {bool selected = false, String? route}) {
    return InkWell(
      onTap: () {
        if (route != null && !selected) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
              size: 26,
              color: selected
                  ? const Color(0xFF0D5A2A)
                  : Colors.black54),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: selected
                  ? const Color(0xFF0D5A2A)
                  : Colors.black54,
              fontWeight:
                  selected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
