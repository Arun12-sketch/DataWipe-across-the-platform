// import 'package:flutter/material.dart';
// import 'otp_verification.dart';

// class SignupPage extends StatefulWidget {
//   const SignupPage({super.key});

//   @override
//   State<SignupPage> createState() => _SignupPageState();
// }

// class _SignupPageState extends State<SignupPage> {
//   bool showPassword = false;
//   bool showConfirmPassword = false;

//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final passController = TextEditingController();
//   final confirmPassController = TextEditingController();

//   void _register() {
//     if (passController.text != confirmPassController.text) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Passwords do not match")),
//       );
//       return;
//     }

//     // Navigator.push(
//     //   context,
//     //   MaterialPageRoute(builder: (_) => const OTPVerificationPage()),
//     // );
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => OTPVerificationPage(
//           email: emailController.text,
//           password: passController.text,
//           isSignup: true,   // SIGNUP MODE
//         ),
//       ),
//     );

//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 25),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 20),

//               // Back Button
//               IconButton(
//                 icon: const Icon(Icons.arrow_back),
//                 onPressed: () => Navigator.pop(context),
//               ),

//               // Logo
//               Center(
//                 child: Image.asset(
//                   "assets/images/1.png",
//                   width: 160,
//                 ),
//               ),

//               const SizedBox(height: 15),

//               const Text(
//                 "Create your Account",
//                 style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
//               ),

//               const SizedBox(height: 30),

//               // FULL NAME
//               const Text("Full Name"),
//               TextField(
//                 controller: nameController,
//                 decoration: InputDecoration(
//                   hintText: "Enter full name",
//                   filled: true,
//                   fillColor: Colors.grey.shade200,
//                   border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12)),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // EMAIL
//               const Text("Email"),
//               TextField(
//                 controller: emailController,
//                 decoration: InputDecoration(
//                   hintText: "Enter email",
//                   filled: true,
//                   fillColor: Colors.grey.shade200,
//                   border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12)),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // PASSWORD
//               const Text("Password"),
//               TextField(
//                 controller: passController,
//                 obscureText: !showPassword,
//                 decoration: InputDecoration(
//                   hintText: "Create password",
//                   filled: true,
//                   fillColor: Colors.grey.shade200,
//                   border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12)),
//                   suffixIcon: IconButton(
//                     icon: Icon(
//                         showPassword ? Icons.visibility : Icons.visibility_off),
//                     onPressed: () {
//                       setState(() => showPassword = !showPassword);
//                     },
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // CONFIRM PASSWORD
//               const Text("Confirm Password"),
//               TextField(
//                 controller: confirmPassController,
//                 obscureText: !showConfirmPassword,
//                 decoration: InputDecoration(
//                   hintText: "Confirm password",
//                   filled: true,
//                   fillColor: Colors.grey.shade200,
//                   border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12)),
//                   suffixIcon: IconButton(
//                     icon: Icon(showConfirmPassword
//                         ? Icons.visibility
//                         : Icons.visibility_off),
//                     onPressed: () {
//                       setState(() =>
//                           showConfirmPassword = !showConfirmPassword);
//                     },
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 30),

//               // REGISTER BUTTON
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green.shade700,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   onPressed: _register,
//                   child: const Text(
//                     "Register",
//                     style: TextStyle(fontSize: 18, color: Colors.white),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 40),

//               // FOOTER IMAGE
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Image.asset(
//                   "assets/images/footer.png",
//                   width: 150,
//                   opacity: const AlwaysStoppedAnimation(0.5),
//                 ),
//               ),

//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
// //     );import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'otp_verification.dart';
import 'generated/app_localizations.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool showPassword = false;
  bool showConfirmPassword = false;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passController = TextEditingController();
  final confirmPassController = TextEditingController();

  // =============================
  //     SIGNUP FUNCTION (API)
  // =============================
  void _register() async {
    final t = AppLocalizations.of(context)!;

    if (passController.text != confirmPassController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.confirmPassword)),
      );
      return;
    }

    if (phoneController.text.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.enterPhoneNumber)),
      );
      return;
    }

    final url =
        Uri.parse("https://auth.bharatwipe.online/codewipe/auth/signup");

    final data = {
      "name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "phone": phoneController.text.trim(),
      "password": passController.text.trim(),
    };

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(t.enterOtpSentTo)),
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OTPVerificationPage(
              email: emailController.text.trim(),
              password: passController.text.trim(),
              isSignup: true,
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${t.register} failed: ${response.body}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),

              Center(
                child: Image.asset(
                  "assets/images/1.png",
                  width: 160,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                t.createYourAccount,
                style: const TextStyle(
                    fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 30),

              // Full Name
              Text(t.fullName),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: t.enterYourName,
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),

              const SizedBox(height: 20),

              // Email
              Text(t.email),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: t.enterEmail,
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),

              const SizedBox(height: 20),

              // Phone Number
              Text(t.phoneNumber),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: t.enterPhoneNumber,
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),

              const SizedBox(height: 20),

              // Password
              Text(t.passwordLabel),
              TextField(
                controller: passController,
                obscureText: !showPassword,
                decoration: InputDecoration(
                  hintText: t.createPassword,
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  suffixIcon: IconButton(
                    icon: Icon(
                      showPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() => showPassword = !showPassword);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Confirm Password
              Text(t.confirmPassword),
              TextField(
                controller: confirmPassController,
                obscureText: !showConfirmPassword,
                decoration: InputDecoration(
                  hintText: t.confirmPassword,
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  suffixIcon: IconButton(
                    icon: Icon(
                      showConfirmPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() =>
                          showConfirmPassword = !showConfirmPassword);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // REGISTER BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _register,
                  child: Text(
                    t.register,
                    style: const TextStyle(
                        fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              Align(
                alignment: Alignment.centerLeft,
                child: Image.asset(
                  "assets/images/footer.png",
                  width: 150,
                  opacity: const AlwaysStoppedAnimation(0.5),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
