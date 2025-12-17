// import 'package:flutter/material.dart';
// import 'dashboard.dart';
// import 'wipe.dart';
// import 'certificates_page.dart';
// import 'verify_certificate_page.dart';

// class DownloadCertificatePage extends StatelessWidget {
//   const DownloadCertificatePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,

//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               // ---------------- HEADER ----------------
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       Icon(Icons.cleaning_services_rounded,
//                           color: Colors.green, size: 30),
//                       const SizedBox(width: 8),
//                       const Text("BharatWipe",
//                           style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold)),
//                     ],
//                   ),
//                   Row(
//                     children: const [
//                       Icon(Icons.support_agent, color: Colors.black87),
//                       SizedBox(width: 16),
//                       Icon(Icons.language, color: Colors.black87),
//                       SizedBox(width: 16),
//                       Icon(Icons.power_settings_new,
//                           color: Colors.green, size: 28),
//                     ],
//                   )
//                 ],
//               ),

//               const SizedBox(height: 25),

//               // ---------------- CERTIFICATE IMAGE BOX ----------------
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.grey.shade400),
//                 ),
//                 child: Image.asset(
//                   "assets/images/certificate_sample.png",
//                   fit: BoxFit.cover,
//                 ),
//               ),

//               const SizedBox(height: 30),

//               // ---------------- DOWNLOAD BUTTON ----------------
//               SizedBox(
//                 width: 200,
//                 height: 48,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green.shade700,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30))),
//                   onPressed: () {
//                     // TODO: Add actual download logic
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text("Download started..."),
//                       ),
//                     );
//                   },
//                   child: const Text("Download",
//                       style: TextStyle(
//                           fontSize: 18, fontWeight: FontWeight.bold)),
//                 ),
//               ),

//               const SizedBox(height: 15),

//               // ---------------- VERIFY BUTTON ----------------
//               SizedBox(
//                 width: 200,
//                 height: 48,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green.shade700,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30))),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => const VerifyCertificatePage(),
//                       ),
//                     );
//                   },
//                   child: const Text("Verify",
//                       style: TextStyle(
//                           fontSize: 18, fontWeight: FontWeight.bold)),
//                 ),
//               ),

//               const SizedBox(height: 80),
//             ],
//           ),
//         ),
//       ),

//       bottomNavigationBar: _bottomNavBar(context),
//     );
//   }

//   // ---------------- BOTTOM NAVIGATION ----------------
//   Widget _bottomNavBar(BuildContext context) {
//     return Container(
//       height: 68,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border(top: BorderSide(color: Colors.grey.shade300)),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           _BottomNavItem(
//             icon: Icons.dashboard,
//             label: "Dashboard",
//             onTap: () {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => const DashboardPage()),
//               );
//             },
//           ),
//           _BottomNavItem(
//             icon: Icons.storage,
//             label: "Wipe Data",
//             onTap: () {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => const WipePage()),
//               );
//             },
//           ),
//           _BottomNavItem(
//             icon: Icons.picture_as_pdf,
//             label: "Certificates",
//             active: true,
//             onTap: () {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => const CertificatesPage()),
//               );
//             },
//           ),
//           _BottomNavItem(
//             icon: Icons.verified_user,
//             label: "Verify",
//             onTap: () {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => const VerifyCertificatePage()),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _BottomNavItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final bool active;
//   final VoidCallback? onTap;

//   const _BottomNavItem({
//     required this.icon,
//     required this.label,
//     this.active = false,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, color: active ? Colors.green : Colors.grey, size: 26),
//           Text(label,
//               style: TextStyle(
//                 color: active ? Colors.green : Colors.grey,
//                 fontSize: 12,
//               )),
//         ],
//       ),
//     );
//   }
// }
import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart';   // <-- REQUIRED FOR MethodChannel

import 'dashboard.dart';
import 'wipe.dart';
import 'certificates_page.dart';
import 'verify_certificate_page.dart';

class DownloadCertificatePage extends StatelessWidget {
  final String certificateId;
  final String certificateImageUrl;

  const DownloadCertificatePage({
    super.key,
    required this.certificateId,
    required this.certificateImageUrl,
  });

  // ================== DOWNLOAD CERTIFICATE (HARD-CODED PATH) ==================
  // Future<void> downloadCertificate(BuildContext context) async {
  //   try {
  //     final response = await http.get(Uri.parse(certificateImageUrl));

  //     if (response.statusCode == 200) {
  //       // 🔥 Always download to user Downloads folder
  //       final home = Platform.environment['HOME'];   // /home/darshan
  //       final savePath = "$home/Downloads/$certificateId.png";

  //       final file = File(savePath);
  //       await file.writeAsBytes(response.bodyBytes);

  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("Downloaded to:\n$savePath")),
  //       );
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text("Download failed")),
  //       );
  //     }
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("Error: $e")),
  //     );
  //   }
  // }
// Future<void> downloadCertificate(BuildContext context) async {
//   try {
//     final response = await http.get(Uri.parse(certificateImageUrl));

//     if (response.statusCode == 200) {
//       String home;

//       // ✅ Works even if app is run as root
//       if (Platform.environment.containsKey("SUDO_USER")) {
//         final sudoUser = Platform.environment["SUDO_USER"]!;
//         home = "/home/$sudoUser";
//       } else {
//         home = Platform.environment["HOME"] ?? "/home";
//       }

//       final downloadDir = Directory("$home/Downloads");

//       if (!downloadDir.existsSync()) {
//         downloadDir.createSync(recursive: true);
//       }

//       final savePath = "$home/Downloads/$certificateId.png";

//       final file = File(savePath);
//       await file.writeAsBytes(response.bodyBytes);

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("✅ Downloaded to:\n$savePath")),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("❌ Download failed")),
//       );
//     }
//   } catch (e) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("❌ Error: $e")),
//     );
//   }
// }
Future<void> downloadCertificate(BuildContext context) async {
  try {
    final response = await http.get(Uri.parse(certificateImageUrl));

    if (response.statusCode != 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ Download failed")),
      );
      return;
    }

    // ======================= ANDROID DOWNLOAD ===========================
    if (Platform.isAndroid) {
      final bytes = response.bodyBytes;

      const channel = MethodChannel("com.example.codewipe/downloads");

      final savedPath = await channel.invokeMethod("saveToDownloads", {
        "fileName": "$certificateId.png",
        "bytes": bytes,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("📥 Saved to Downloads:\n$savedPath")),
      );
      return;
    }

    // ======================= LINUX DOWNLOAD ==============================
    String home;

    if (Platform.environment.containsKey("SUDO_USER")) {
      final sudoUser = Platform.environment["SUDO_USER"]!;
      home = "/home/$sudoUser";
    } else {
      home = Platform.environment["HOME"] ?? "/home";
    }

    final downloadDir = Directory("$home/Downloads");
    if (!downloadDir.existsSync()) {
      downloadDir.createSync(recursive: true);
    }

    final savePath = "$home/Downloads/$certificateId.png";
    final file = File(savePath);
    await file.writeAsBytes(response.bodyBytes);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("📥 Saved to:\n$savePath")),
    );

  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("❌ Error: $e")),
    );
  }
}



//   Future<void> downloadCertificate(BuildContext context) async {
//   try {
//     final response = await http.get(Uri.parse(certificateImageUrl));

//     if (response.statusCode == 200) {
//       final home = Platform.environment['HOME']; // /root
//       final downloadDir = Directory("$home/Downloads");

//       // ✅ Auto-create Downloads if missing
//       if (!downloadDir.existsSync()) {
//         downloadDir.createSync(recursive: true);
//       }

//       final savePath = "$home/Downloads/$certificateId.png";

//       final file = File(savePath);
//       await file.writeAsBytes(response.bodyBytes);

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Downloaded to:\n$savePath")),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Download failed")),
//       );
//     }
//   } catch (e) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Error: $e")),
//     );
//   }
// }


  // ================== UI ==================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // ---------------- HEADER ----------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.cleaning_services_rounded,
                          color: Colors.green, size: 30),
                      const SizedBox(width: 8),
                      const Text(
                        "BharatWipe",
                        style:
                            TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Row(
                    children:  [
                      IconButton(
                        icon: const Icon(Icons.support_agent, color: Colors.black),
                        onPressed: () {
                          Navigator.pushNamed(context, '/chatbot');
                        },
                      ),
                      Icon(Icons.language, color: Colors.black87),
                      SizedBox(width: 16),
                      Icon(Icons.power_settings_new,
                          color: Colors.green, size: 28),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 25),

              // ---------------- CERTIFICATE IMAGE BOX ----------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: Image.network(
                  certificateImageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Text(
                    "Unable to load certificate",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ---------------- DOWNLOAD BUTTON ----------------
              SizedBox(
                width: 200,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () => downloadCertificate(context),
                  child: const Text(
                    "Download",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // ---------------- VERIFY BUTTON ----------------
              SizedBox(
                width: 200,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VerifyCertificatePage(
                          certificateId: certificateId,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "Verify",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _bottomNavBar(context),
    );
  }

  // ---------------- BOTTOM NAV ----------------
  Widget _bottomNavBar(BuildContext context) {
    return Container(
      height: 68,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _BottomNavItem(
            icon: Icons.dashboard,
            label: "Dashboard",
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const DashboardPage()),
              );
            },
          ),
          _BottomNavItem(
            icon: Icons.storage,
            label: "Wipe Data",
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const WipePage()),
              );
            },
          ),
          _BottomNavItem(
            icon: Icons.picture_as_pdf,
            label: "Certificates",
            active: true,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CertificatesPage()),
              );
            },
          ),
          _BottomNavItem(
            icon: Icons.verified_user,
            label: "Verify",
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const VerifyCertificatePage()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback? onTap;

  const _BottomNavItem({
    required this.icon,
    required this.label,
    this.active = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: active ? Colors.green : Colors.grey, size: 26),
          Text(
            label,
            style: TextStyle(
              color: active ? Colors.green : Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}