import 'package:flutter/material.dart';
import 'download_certificate_page.dart';
import 'dashboard.dart';
import 'wipe.dart';
import 'certificates_page.dart';

class GenerateCertificatePage extends StatelessWidget {
  const GenerateCertificatePage({super.key});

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
                      const Text(
                        "BharatWipe",
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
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

              // -------- PROCESSING BAR --------
              _whiteBox(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Processing",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      minHeight: 6,
                      value: 0.6,
                      color: Colors.green,
                      backgroundColor: Colors.green.shade100,
                    )
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // -------- SUCCESS BAR --------
              _whiteBox(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Successful",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      minHeight: 6,
                      value: 1,
                      color: Colors.green,
                      backgroundColor: Colors.green.shade100,
                    )
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // -------- SUMMARY --------
              _whiteBox(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Summary:",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    SizedBox(height: 15),

                    Text("Device Name: Sandisk Pendrive"),
                    SizedBox(height: 6),

                    Text("Algorithm: DOD"),
                    SizedBox(height: 6),

                    Text("Certificate Id: CW-001-28112025"),
                    SizedBox(height: 6),

                    Text("Total Time: 11.30am"),
                    SizedBox(height: 6),

                    Text("Date: 28 Nov 2025"),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              // -------- BUTTON --------
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(35),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DownloadCertificatePage(
                          certificateId: "TEMP-ID",
                          certificateImageUrl: "https://dummyimage.com/600x400/000/fff.png",
                        ),

                      ),
                    );
                  },
                  child: const Text(
                    "Generate Certificate",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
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

  // -------- Reusable White Box --------
  static Widget _whiteBox(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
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
            label: "Dashboard",
            icon: Icons.dashboard,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const DashboardPage()),
              );
            },
          ),
          _BottomNavItem(
            label: "Wipe Data",
            icon: Icons.storage,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const WipePage()),
              );
            },
          ),
          _BottomNavItem(
            label: "Certificates",
            icon: Icons.picture_as_pdf,
            active: true,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const CertificatesPage()),
              );
            },
          ),
          _BottomNavItem(
            label: "Verify",
            icon: Icons.verified_user,
            onTap: () {},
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
                color: active ? Colors.green : Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
