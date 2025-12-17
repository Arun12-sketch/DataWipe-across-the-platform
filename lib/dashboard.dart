// // import 'package:flutter/material.dart';
// // import 'wipe.dart';
// // import 'certificates_page.dart';
// // import 'verify_certificate_page.dart';

// // class DashboardPage extends StatelessWidget {
// //   const DashboardPage({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       bottomNavigationBar: _buildBottomNav(context),
// //       body: SafeArea(
// //         child: SingleChildScrollView(
// //           padding: const EdgeInsets.all(16),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               // Header
// //               Row(
// //                 children: [
// //                   Icon(Icons.cleaning_services_rounded,
// //                       color: Colors.green, size: 32),
// //                   const SizedBox(width: 8),
// //                   const Text(
// //                     "BharatWipe",
// //                     style: TextStyle(
// //                       fontSize: 26,
// //                       fontWeight: FontWeight.bold,
// //                       color: Colors.black,
// //                     ),
// //                   ),
// //                 ],
// //               ),

// //               const SizedBox(height: 20),

// //               // Stats Row 1
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   _buildStatCard("Total Devices Wiped", "60"),
// //                   _buildStatCard("Certificates Generated", "60"),
// //                 ],
// //               ),

// //               const SizedBox(height: 16),

// //               // Stats Row 2
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                 children: [
// //                   _buildStatCard("Verified Certificates", "60"),
// //                   const SizedBox(width: 160),
// //                 ],
// //               ),

// //               const SizedBox(height: 25),

// //               // Recent Wipe Status Card
// //               Container(
// //                 width: double.infinity,
// //                 padding: const EdgeInsets.all(18),
// //                 decoration: BoxDecoration(
// //                   color: Colors.white,
// //                   borderRadius: BorderRadius.circular(16),
// //                   boxShadow: [
// //                     BoxShadow(
// //                       color: Colors.grey.shade300,
// //                       offset: const Offset(0, 3),
// //                       blurRadius: 8,
// //                     ),
// //                   ],
// //                 ),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: const [
// //                     Text(
// //                       "Recently Wipe Status",
// //                       style: TextStyle(
// //                         fontSize: 18,
// //                         fontWeight: FontWeight.bold,
// //                       ),
// //                     ),
// //                     SizedBox(height: 12),
// //                     Text("Device Name : Sandisk Pendrive 4.3GB"),
// //                     SizedBox(height: 6),
// //                     Text("Algorithm : DOD"),
// //                     SizedBox(height: 12),
// //                     Text(
// //                       "Certificate ID : 4475555555554545454546454548dsf5sdf6sd6fsdf",
// //                     ),
// //                     SizedBox(height: 16),
// //                     Row(
// //                       children: [
// //                         Icon(Icons.check_circle, color: Colors.green),
// //                         SizedBox(width: 6),
// //                         Text(
// //                           "100% Wipe Successful",
// //                           style: TextStyle(
// //                             color: Colors.green,
// //                             fontWeight: FontWeight.bold,
// //                           ),
// //                         ),
// //                       ],
// //                     )
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   // ------------------------
// //   // CARD WIDGET
// //   // ------------------------
// //   Widget _buildStatCard(String title, String value) {
// //     return Container(
// //       width: 160,
// //       padding: const EdgeInsets.all(16),
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(14),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.grey.shade300,
// //             blurRadius: 6,
// //             offset: const Offset(0, 2),
// //           ),
// //         ],
// //       ),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text(title,
// //               style:
// //                   const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
// //           const SizedBox(height: 10),
// //           Text(value,
// //               style:
// //                   const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
// //         ],
// //       ),
// //     );
// //   }

// //   // ------------------------
// //   // BOTTOM NAVIGATION BAR
// //   // ------------------------
// //   Widget _buildBottomNav(BuildContext context) {
// //     return Container(
// //       height: 65,
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         border: Border(top: BorderSide(color: Colors.grey.shade300)),
// //       ),
// //       child: Row(
// //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //         children: [
// //           _BottomNavItem(
// //             label: "Dashboard",
// //             icon: Icons.dashboard,
// //             active: true,
// //             onTap: () {},
// //           ),
// //           _BottomNavItem(
// //             label: "Wipe Data",
// //             icon: Icons.storage,
// //             onTap: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(builder: (_) => const WipePage()),
// //               );
// //             },
// //           ),
// //           _BottomNavItem(
// //             label: "Certificates",
// //             icon: Icons.picture_as_pdf,
// //             onTap: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(builder: (_) => const CertificatesPage()),
// //               );
// //             },
// //           ),
// //           _BottomNavItem(
// //             label: "Verify",
// //             icon: Icons.verified_user,
// //             onTap: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(
// //                     builder: (_) => const VerifyCertificatePage()),
// //               );
// //             },
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // -----------------------------
// // // BOTTOM NAV ITEM WIDGET
// // // -----------------------------
// // class _BottomNavItem extends StatelessWidget {
// //   final String label;
// //   final IconData icon;
// //   final bool active;
// //   final VoidCallback? onTap;

// //   const _BottomNavItem({
// //     required this.label,
// //     required this.icon,
// //     this.active = false,
// //     this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return InkWell(
// //       onTap: onTap,
// //       child: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           Icon(icon, color: active ? Colors.green : Colors.grey, size: 26),
// //           Text(
// //             label,
// //             style: TextStyle(
// //               color: active ? Colors.green : Colors.grey,
// //               fontSize: 12,
// //             ),
// //           )
// //         ],
// //       ),
// //     );
// //   }
// // }
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// import 'wipe.dart';
// import 'certificates_page.dart';
// import 'verify_certificate_page.dart';
// import 'global_user.dart';

// class DashboardPage extends StatefulWidget {
//   const DashboardPage({super.key});

//   @override
//   State<DashboardPage> createState() => _DashboardPageState();
// }

// class _DashboardPageState extends State<DashboardPage> {
//   int verifiedCount = 0;
//   bool loading = true;

//   // TODO: Replace this with actual logged-in username stored in your app
//   String currentUser = GlobalUser.username;

//   @override
//   void initState() {
//     super.initState();
//     fetchVerifiedCount();
//   }

//   // ---------------------------
//   // FETCH VERIFIED COUNT FROM API
//   // ---------------------------
//   Future<void> fetchVerifiedCount() async {
//     final url = Uri.parse(
//         "http://cerficate.bharatwipe.online/verify/count/$currentUser");

//     try {
//       final response = await http.get(url);
//       final data = jsonDecode(response.body);

//       setState(() {
//         verifiedCount = data["verified_count"];
//         loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         verifiedCount = 0;
//         loading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       bottomNavigationBar: _buildBottomNav(context),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // HEADER
//               Row(
//                 children: [
//                   Icon(Icons.cleaning_services_rounded,
//                       color: Colors.green, size: 32),
//                   const SizedBox(width: 8),
//                   const Text(
//                     "BharatWipe",
//                     style: TextStyle(
//                       fontSize: 26,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               // -----------------------
//               // Stats Row 1
//               // -----------------------
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   _buildStatCard("Total Devices Wiped", "60"),
//                   _buildStatCard("Certificates Generated", "60"),
//                 ],
//               ),

//               const SizedBox(height: 16),

//               // -----------------------
//               // Stats Row 2
//               // -----------------------
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   _buildStatCard(
//                     "Verified Certificates",
//                     loading ? "..." : verifiedCount.toString(),
//                   ),
//                   const SizedBox(width: 160),
//                 ],
//               ),

//               const SizedBox(height: 25),

//               // -----------------------
//               // RECENT WIPE STATUS CARD
//               // -----------------------
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(18),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.shade300,
//                       offset: const Offset(0, 3),
//                       blurRadius: 8,
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text(
//                       "Recently Wipe Status",
//                       style:
//                           TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(height: 12),
//                     Text("Device Name : Sandisk Pendrive 4.3GB"),
//                     SizedBox(height: 6),
//                     Text("Algorithm : DOD"),
//                     SizedBox(height: 12),
//                     Text(
//                       "Certificate ID : 4475555555554545454546454548dsf5sdf6sd6fsdf",
//                     ),
//                     SizedBox(height: 16),
//                     Row(
//                       children: [
//                         Icon(Icons.check_circle, color: Colors.green),
//                         SizedBox(width: 6),
//                         Text(
//                           "100% Wipe Successful",
//                           style: TextStyle(
//                             color: Colors.green,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ---------------------------
//   // CARD WIDGET
//   // ---------------------------
//   Widget _buildStatCard(String title, String value) {
//     return Container(
//       width: 160,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade300,
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title,
//               style:
//                   const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
//           const SizedBox(height: 10),
//           Text(
//             value,
//             style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }

//   // ---------------------------
//   // BOTTOM NAVIGATION BAR
//   // ---------------------------
//   Widget _buildBottomNav(BuildContext context) {
//     return Container(
//       height: 65,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border(top: BorderSide(color: Colors.grey.shade300)),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           _BottomNavItem(
//             label: "Dashboard",
//             icon: Icons.dashboard,
//             active: true,
//             onTap: () {},
//           ),
//           _BottomNavItem(
//             label: "Wipe Data",
//             icon: Icons.storage,
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const WipePage()),
//               );
//             },
//           ),
//           _BottomNavItem(
//             label: "Certificates",
//             icon: Icons.picture_as_pdf,
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const CertificatesPage()),
//               );
//             },
//           ),
//           _BottomNavItem(
//             label: "Verify",
//             icon: Icons.verified_user,
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (_) => const VerifyCertificatePage()),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ------------------------------------------
// // BOTTOM NAV ITEM WIDGET
// // ------------------------------------------
// class _BottomNavItem extends StatelessWidget {
//   final String label;
//   final IconData icon;
//   final bool active;
//   final VoidCallback? onTap;

//   const _BottomNavItem({
//     required this.label,
//     required this.icon,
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
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'wipe.dart';
import 'certificates_page.dart';
import 'verify_certificate_page.dart';
import 'global_user.dart';

// ------------------------------------------
// BOTTOM NAV ITEM WIDGET
// ------------------------------------------
class _BottomNavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback? onTap;

  const _BottomNavItem({
    super.key,
    required this.label,
    required this.icon,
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
          )
        ],
      ),
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int verifiedCount = 0;
  int totalWipes = 0;
  int certificatesGenerated = 0;

  bool loading = true;

  String currentUser = GlobalUser.username;

  @override
  void initState() {
    super.initState();
    fetchDashboardData();
    fetchVerifiedCount();
  }

  // ------------------------------------------
  // FETCH VERIFIED CERTIFICATE COUNT
  // ------------------------------------------
  Future<void> fetchVerifiedCount() async {
    final url = Uri.parse(
        "http://cerficate.bharatwipe.online/verify/count/$currentUser");

    try {
      final response = await http.get(url);
      final data = jsonDecode(response.body);

      setState(() {
        verifiedCount = data["verified_count"];
      });
    } catch (e) {
      setState(() => verifiedCount = 0);
    }
  }

  // ------------------------------------------
  // FETCH TOTAL DEVICES WIPED + CERT GENERATED
  // ------------------------------------------
  Future<void> fetchDashboardData() async {
    final url = Uri.parse(
        "https://auth.bharatwipe.online/codewipe/dashboard/metrics");

    try {
      final response = await http.get(url);
      final data = jsonDecode(response.body);

      setState(() {
        totalWipes = data["total_wipes"];
        certificatesGenerated = data["total_wipes"]; // 1 wipe = 1 certificate
        loading = false;
      });
    } catch (e) {
      setState(() {
        totalWipes = 0;
        certificatesGenerated = 0;
        loading = false;
      });
    }
  }

  // ------------------------------------------
  // UI STARTS
  // ------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _buildBottomNav(context),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                children: [
                  Icon(Icons.cleaning_services_rounded,
                      color: Colors.green, size: 32),
                  const SizedBox(width: 8),
                  const Text(
                    "BharatWipe",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Stats Row 1
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatCard(
                    "Total Devices Wiped",
                    loading ? "..." : totalWipes.toString(),
                  ),
                  _buildStatCard(
                    "Certificates Generated",
                    loading ? "..." : certificatesGenerated.toString(),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Stats Row 2
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatCard(
                    "Verified Certificates",
                    loading ? "..." : verifiedCount.toString(),
                  ),
                  const SizedBox(width: 160),
                ],
              ),

              const SizedBox(height: 25),

              // RECENT WIPE STATUS (unchanged UI)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      offset: const Offset(0, 3),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Recently Wipe Status",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),
                    Text("Device Name : Sandisk Pendrive 4.3GB"),
                    SizedBox(height: 6),
                    Text("Algorithm : DOD"),
                    SizedBox(height: 12),
                    Text(
                      "Certificate ID : 4475555555554545454546454548dsf5sdf6sd6fsdf",
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green),
                        SizedBox(width: 6),
                        Text(
                          "100% Wipe Successful",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // CARD UI
  Widget _buildStatCard(String title, String value) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // BOTTOM NAV
  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 65,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const _BottomNavItem(
            label: "Dashboard",
            icon: Icons.dashboard,
            active: true,
          ),
          _BottomNavItem(
            label: "Wipe Data",
            icon: Icons.storage,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WipePage()),
              );
            },
          ),
          _BottomNavItem(
            label: "Certificates",
            icon: Icons.picture_as_pdf,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CertificatesPage()),
              );
            },
          ),
          _BottomNavItem(
            label: "Verify",
            icon: Icons.verified_user,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const VerifyCertificatePage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
