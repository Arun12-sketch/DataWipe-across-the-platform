import 'dart:io';
import 'package:flutter/material.dart';
import 'android_ui.dart';
import 'linux_ui.dart';

class WipePage extends StatefulWidget {
  const WipePage({super.key});

  @override
  State<WipePage> createState() => _WipePageState();
}

class _WipePageState extends State<WipePage> {
  @override
  void initState() {
    super.initState();

    // Delay for 1 frame so context is available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _openCorrectUI();
    });
  }

  void _openCorrectUI() {
    if (Platform.isAndroid) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AndroidWipeScreen()),
      );
    } else if (Platform.isLinux) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MyAppLinux()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Unsupported Platform")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show a blank loading screen for 0.3 sec while redirecting
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: CircularProgressIndicator(color: Colors.green),
      ),
    );
  }
}
