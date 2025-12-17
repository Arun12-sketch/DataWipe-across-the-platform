// import 'package:flutter/material.dart';
// import 'dashboard.dart';
// import 'wipe.dart';
// import 'verify_certificate_page.dart';

// class CertificatesPage extends StatelessWidget {
//   const CertificatesPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,

//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               // -------- HEADER --------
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

//               const SizedBox(height: 20),

//               _certificateCard(),
//               const SizedBox(height: 20),

//               _certificateCard(),
//               const SizedBox(height: 20),

//               _certificateCard(),
//               const SizedBox(height: 80),
//             ],
//           ),
//         ),
//       ),

//       bottomNavigationBar: _bottomNavBar(context),
//     );
//   }

//   // -------- Certificate Card UI --------
//   Widget _certificateCard() {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: const [
//               Text("Device Name / Serial Number",
//                   style: TextStyle(fontSize: 14)),
//               SizedBox(height: 12),
//               Text("Download Certificate",
//                   style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w700,
//                       color: Colors.green)),
//             ],
//           ),
//           const Icon(Icons.arrow_circle_right_outlined,
//               size: 26, color: Colors.green)
//         ],
//       ),
//     );
//   }

//   // -------- Bottom Navigation --------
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
//             label: "Dashboard",
//             icon: Icons.dashboard,
//             onTap: () {
//               Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (_) => const DashboardPage()));
//             },
//           ),
//           _BottomNavItem(
//             label: "Wipe Data",
//             icon: Icons.storage,
//             onTap: () {
//               Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (_) => const WipePage()));
//             },
//           ),
//           const _BottomNavItem(
//             label: "Certificates",
//             icon: Icons.picture_as_pdf,
//             active: true,
//           ),
//           _BottomNavItem(
//             label: "Verify",
//             icon: Icons.verified_user,
//             onTap: () {
//               Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(
//                       builder: (_) => const VerifyCertificatePage()));
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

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
//                 color: active ? Colors.green : Colors.grey, fontSize: 12),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'wipe.dart';
import 'verify_certificate_page.dart';
import 'generated/l10n.dart';

class CertificatesPage extends StatelessWidget {
  const CertificatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // -------- HEADER --------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.cleaning_services_rounded,
                          color: Colors.green, size: 30),
                      const SizedBox(width: 8),

                      // BharatWipe (Translated)
                      Text(
                        S.of(context).bharatWipe,
                        style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.support_agent, color: Colors.black),
                        onPressed: () {
                          Navigator.pushNamed(context, '/chatbot');
                        },
                      ),
                      const Icon(Icons.language, color: Colors.black87),
                      const SizedBox(width: 16),
                      const Icon(Icons.power_settings_new,
                          color: Colors.green, size: 28),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 20),

              _certificateCard(context),
              const SizedBox(height: 20),

              _certificateCard(context),
              const SizedBox(height: 20),

              _certificateCard(context),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _bottomNavBar(context),
    );
  }

  // -------- Certificate Card UI --------
  Widget _certificateCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Device name / Serial number (Translated)
              Text(
                S.of(context).deviceNameOrSerial,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 12),

              // Download certificate (Translated)
              Text(
                S.of(context).downloadCertificate,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const Icon(Icons.arrow_circle_right_outlined,
              size: 26, color: Colors.green)
        ],
      ),
    );
  }

  // -------- Bottom Navigation --------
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
            label: S.of(context).dashboard,
            icon: Icons.dashboard,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const DashboardPage()),
              );
            },
          ),

          _BottomNavItem(
            label: S.of(context).wipeData,
            icon: Icons.storage,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const WipePage()),
              );
            },
          ),

          _BottomNavItem(
            label: S.of(context).verifiedCertificate,
            icon: Icons.picture_as_pdf,
            active: true,
          ),

          _BottomNavItem(
            label: S.of(context).verifyOtp,
            icon: Icons.verified_user,
            onTap: () {
              Navigator.pushReplacement(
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

class _BottomNavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback? onTap;

  const _BottomNavItem({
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
                color: active ? Colors.green : Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
