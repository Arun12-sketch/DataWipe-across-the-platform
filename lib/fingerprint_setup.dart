import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

import 'wipe.dart';
import 'dashboard.dart';

class FingerprintSetupPage extends StatefulWidget {
  final String redirectToPage; // "wipe" or "dashboard"

  const FingerprintSetupPage({super.key, required this.redirectToPage});

  @override
  State<FingerprintSetupPage> createState() => _FingerprintSetupPageState();
}

class _FingerprintSetupPageState extends State<FingerprintSetupPage> {
  final LocalAuthentication auth = LocalAuthentication();
  bool isChecking = true;
  String message = "Waiting for fingerprint...";

  Future<void> authenticate() async {
    try {
      // 1️⃣ Check if biometrics are supported
      bool isSupported = await auth.isDeviceSupported();
      if (!isSupported) {
        setState(() => message = "Biometric authentication not supported");
        return;
      }

      // 2️⃣ Check if any biometrics are enrolled
      bool canCheck = await auth.canCheckBiometrics;
      if (!canCheck) {
        setState(() => message = "No fingerprint enrolled. Add one in settings.");
        return;
      }

      // 3️⃣ Available biometrics
      final available = await auth.getAvailableBiometrics();
      print("Available biometrics: $available");

      // 4️⃣ Call fingerprint authentication popup
      bool isAuthenticated = await auth.authenticate(
        localizedReason: "Scan your fingerprint to continue",
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
          useErrorDialogs: true, // IMPORTANT!
        ),
      );

      if (!mounted) return;

      if (isAuthenticated) {
        // Success → navigate
        if (widget.redirectToPage == "wipe") {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const WipePage()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const DashboardPage()),
          );
        }
      } else {
        setState(() => message = "Authentication failed. Try again.");
      }
    } catch (e) {
      print("Fingerprint error: $e");
      setState(() => message = "Error: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    authenticate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          message,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
