// import 'package:flutter/material.dart';

// // Correct imports for navigation
// import 'dashboard.dart';
// import 'wipe.dart';
// import 'certificates_page.dart';

// class VerifyCertificatePage extends StatelessWidget {
//   final String? certificateId; // ✅ OPTIONAL now

//   const VerifyCertificatePage({
//     super.key,
//     this.certificateId, // ✅ NOT required anymore
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,

//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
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
//                       const Text(
//                         "BharatWipe",
//                         style: TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Row(
//                     children:  [
//                       IconButton(
//                         icon: const Icon(Icons.support_agent, color: Colors.black),
//                         onPressed: () {
//                           Navigator.pushNamed(context, '/chatbot');
//                         },
//                       ),
//                       Icon(Icons.language, color: Colors.black87),
//                       SizedBox(width: 16),
//                       Icon(Icons.power_settings_new,
//                           color: Colors.green, size: 28),
//                     ],
//                   )
//                 ],
//               ),

//               const SizedBox(height: 25),

//               // ---------------- UPLOAD JSON ----------------
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(18),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                         color: Colors.grey.shade300,
//                         blurRadius: 8,
//                         offset: const Offset(0, 3))
//                   ],
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: const [
//                     Text(
//                       "Upload JSON File",
//                       style: TextStyle(
//                           fontSize: 16, fontWeight: FontWeight.w600),
//                     ),
//                     Icon(Icons.upload, color: Colors.green, size: 28),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // ---------------- VERIFIED CERTIFICATES ----------------
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(18),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                         color: Colors.grey.shade300,
//                         blurRadius: 8,
//                         offset: const Offset(0, 3))
//                   ],
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: const [
//                     Text(
//                       "Verified Certificates",
//                       style: TextStyle(
//                           fontSize: 16, fontWeight: FontWeight.w600),
//                     ),
//                     Icon(Icons.arrow_forward_ios,
//                         color: Colors.black54, size: 22),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // ---------------- VERIFYING JSON ----------------
//               _whiteBox(
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text(
//                       "Verifying JSON",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     SizedBox(height: 15),
//                     Text("Database match      ✔"),
//                     SizedBox(height: 8),
//                     Text("Certificate integrity      ⏳"),
//                     SizedBox(height: 8),
//                     Text("Blockchain match      ⏳"),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // ---------------- VERIFIED RESULT ----------------
//               _whiteBox(
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text(
//                       "VERIFIED",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     SizedBox(height: 15),
//                     Text("Certificate Integrity      ✔"),
//                     SizedBox(height: 8),
//                     Text("Database match             ✔"),
//                     SizedBox(height: 8),
//                     Text("Blockchain match           ✔"),
//                   ],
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

//   // ---------------- WHITE BOX REUSABLE ----------------
//   static Widget _whiteBox(Widget child) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//               color: Colors.grey.shade300,
//               blurRadius: 8,
//               offset: const Offset(0, 3))
//         ],
//       ),
//       child: child,
//     );
//   }

//   // ---------------- BOTTOM NAVIGATION ----------------
//   Widget _bottomNavBar(BuildContext context) {
//     return Container(
//       height: 70,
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
//             onTap: () {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => const CertificatesPage()),
//               );
//             },
//           ),
//           const _BottomNavItem(
//             icon: Icons.verified_user,
//             label: "Verify",
//             active: true,
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ---------------- NAV ITEM ----------------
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
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon,
//               color: active ? Colors.green : Colors.grey, size: 26),
//           Text(
//             label,
//             style: TextStyle(
//               color: active ? Colors.green : Colors.grey,
//               fontSize: 12,
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'global_user.dart';

// Correct imports for navigation
import 'dashboard.dart';
import 'wipe.dart';
import 'certificates_page.dart';



class VerifyCertificatePage extends StatefulWidget {
  final String? certificateId; // ✅ OPTIONAL now

  const VerifyCertificatePage({
    super.key,
    this.certificateId,
  });

  @override
  State<VerifyCertificatePage> createState() => _VerifyCertificatePageState();
}

class _VerifyCertificatePageState extends State<VerifyCertificatePage> {
  bool isVerifying = false;
  String verifyStatus = "Waiting for certificate upload...";

  // ✅ PICK PNG & VERIFY
  // Future<void> pickAndVerifyImage() async {
  //   final picker = ImagePicker();
  //   final XFile? image =
  //       await picker.pickImage(source: ImageSource.gallery);

  //   if (image == null) return;

  //   setState(() {
  //     isVerifying = true;
  //     verifyStatus = "Uploading certificate...";
  //   });

  //   try {
  //     final request = http.MultipartRequest(
  //       "POST",
  //       Uri.parse("http://cerficate.bharatwipe.online/verify/image"),
  //     );

  //     request.files
  //         .add(await http.MultipartFile.fromPath("file", image.path));

  //     setState(() {
  //       verifyStatus = "Scanning QR code...";
  //     });

  //     final response = await request.send();
  //     final responseData = await response.stream.bytesToString();
  //     final data = jsonDecode(responseData);

  //     setState(() {
  //       isVerifying = false;  
  //       verifyStatus = data["valid"] == true
  //           ? "✅ Certificate Verified Successfully"
  //           : "❌ Certificate Verification Failed";
  //     });
  //   } catch (e) {
  //     setState(() {
  //       isVerifying = false;
  //       verifyStatus = "❌ Verification Error";
  //     });
  //   }
  // }
 Future<void> pickAndVerifyImage() async {
  final picker = ImagePicker();
  final XFile? image =
      await picker.pickImage(source: ImageSource.gallery);

  if (image == null) return;

  setState(() {
    isVerifying = true;
    verifyStatus = "Uploading certificate...";
  });

  try {
    print("=== DEBUG ===");
    print("Username → ${GlobalUser.username}");
    print("Image path → ${image.path}");

    final request = http.MultipartRequest(
      "POST",
      Uri.parse("http://cerficate.bharatwipe.online/verify/image"),
    );

    request.fields["verifier_username"] = GlobalUser.username;

    request.files.add(
      await http.MultipartFile.fromPath("file", image.path),
    );

    print("Sending request → /verify/image");

    // ✅ SEND REQUEST ONLY ONCE
    final streamedResponse = await request.send();
    final responseData = await streamedResponse.stream.bytesToString();

    print("Server Response = $responseData");

    final data = jsonDecode(responseData);

    setState(() {
      isVerifying = false;
      verifyStatus = data["valid"] == true
          ? "✅ Certificate Verified Successfully"
          : "❌ ${data["reason"]}";
    });

  } catch (e) {
    print("Flutter Error → $e");

    setState(() {
      isVerifying = false;
      verifyStatus = "❌ Verification Error";
    });
  }
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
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

              // ---------------- UPLOAD PNG ----------------
              GestureDetector(
                onTap: pickAndVerifyImage,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 8,
                          offset: const Offset(0, 3))
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Upload Certificate PNG",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      Icon(Icons.upload, color: Colors.green, size: 28),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // ---------------- VERIFIED CERTIFICATES ----------------
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 8,
                        offset: const Offset(0, 3))
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Verified Certificates",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    Icon(Icons.arrow_forward_ios,
                        color: Colors.black54, size: 22),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ---------------- LIVE VERIFY STATUS ----------------
              _whiteBox(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Verifying Certificate",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 15),

                    if (isVerifying) ...[
                      const LinearProgressIndicator(color: Colors.green),
                      const SizedBox(height: 10),
                      Text(verifyStatus),
                    ] else ...[
                      Text(verifyStatus),
                    ]
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ---------------- VERIFIED RESULT ----------------
              _whiteBox(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "VERIFIED",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text("Certificate Integrity      ✔"),
                    SizedBox(height: 8),
                    Text("Database match             ✔"),
                    SizedBox(height: 8),
                    Text("Blockchain match           ✔"),
                  ],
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

  // ---------------- WHITE BOX ----------------
  static Widget _whiteBox(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 8,
              offset: const Offset(0, 3))
        ],
      ),
      child: child,
    );
  }

  // ---------------- BOTTOM NAV ----------------
  Widget _bottomNavBar(BuildContext context) {
    return Container(
      height: 70,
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
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CertificatesPage()),
              );
            },
          ),
          const _BottomNavItem(
            icon: Icons.verified_user,
            label: "Verify",
            active: true,
          ),
        ],
      ),
    );
  }
}

// ---------------- NAV ITEM ----------------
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
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon,
              color: active ? Colors.green : Colors.grey, size: 26),
          Text(
            label,
            style: TextStyle(
              color: active ? Colors.green : Colors.grey,
              fontSize: 12,
            ),
          )
        ],
      ),
    );
  }
}
