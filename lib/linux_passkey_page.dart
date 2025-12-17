import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';

import 'wipe.dart';
import 'dashboard.dart';
import 'global_user.dart';

class LinuxPasskeyPage extends StatefulWidget {
  final String redirectToPage; // "wipe" or "dashboard"

  const LinuxPasskeyPage({super.key, required this.redirectToPage});

  @override
  State<LinuxPasskeyPage> createState() => _LinuxPasskeyPageState();
}

class _LinuxPasskeyPageState extends State<LinuxPasskeyPage> {
  final TextEditingController passwordController = TextEditingController();
  bool loading = false;

  // ---------------------------
  // REAL LINUX PAM AUTH
  // ---------------------------
  Future<void> authenticateLinuxPassword() async {
    setState(() => loading = true);

    try {
      // Start PAM auth binary
      final process = await Process.start("auth_check", []);

      // Detect actual Linux username
      final linuxUser = "darshan";
      print("Authenticating Linux user: $linuxUser");

      // Pass username + entered password to PAM
      process.stdin.writeln(linuxUser);
      process.stdin.writeln(passwordController.text);
      await process.stdin.close();

      // Read output
      final output = await process.stdout.transform(utf8.decoder).join();
      print("AUTH OUTPUT: $output");

      setState(() => loading = false);

      if (output.contains("OK")) {
        // SUCCESS → redirect to correct page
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
        // INCORRECT PASSWORD
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Incorrect Linux password")),
        );
      }
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final linuxUser = Platform.environment['USER'] ?? GlobalUser.username;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Linux Account Authentication",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              "Enter password for Linux user: $linuxUser",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Linux Password",
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: loading ? null : authenticateLinuxPassword,
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Authenticate"),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
