// // import 'package:flutter/material.dart';
// // import 'wipe.dart';

// // class OTPVerificationPage extends StatefulWidget {
// //   const OTPVerificationPage({super.key});

// //   @override
// //   State<OTPVerificationPage> createState() => _OTPVerificationPageState();
// // }

// // class _OTPVerificationPageState extends State<OTPVerificationPage> {
// //   final List<TextEditingController> controllers =
// //       List.generate(6, (_) => TextEditingController());
// //   final List<FocusNode> focusNodes =
// //       List.generate(6, (_) => FocusNode());

// //   // Move to next box automatically
// //   void _onOtpTyping(String value, int index) {
// //     if (value.isNotEmpty && index < 5) {
// //       FocusScope.of(context).requestFocus(focusNodes[index + 1]);
// //     }
// //   }

// //   // Get full 6-digit OTP string
// //   String getOtp() {
// //     return controllers.map((c) => c.text).join();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xffe1f3e9),
// //       body: SafeArea(
// //         child: Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 25),
// //           child: Column(
// //             children: [
// //               const SizedBox(height: 15),

// //               Align(
// //                 alignment: Alignment.topLeft,
// //                 child: IconButton(
// //                   icon: const Icon(Icons.arrow_back, size: 28),
// //                   onPressed: () => Navigator.pop(context),
// //                 ),
// //               ),

// //               const SizedBox(height: 10),

// //               Center(
// //                 child: Image.asset(
// //                   "assets/images/1.png",
// //                   width: 160,
// //                 ),
// //               ),

// //               const SizedBox(height: 20),

// //               const Text(
// //                 "OTP Verification",
// //                 style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
// //               ),

// //               const SizedBox(height: 10),

// //               const Text(
// //                 "Enter the 6-digit code sent to your number",
// //                 style: TextStyle(fontSize: 14),
// //               ),

// //               const SizedBox(height: 35),

// //               // Editable OTP input fields
// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //                 children: List.generate(
// //                   6,
// //                   (index) => SizedBox(
// //                     width: 45,
// //                     child: TextField(
// //                       controller: controllers[index],
// //                       focusNode: focusNodes[index],
// //                       keyboardType: TextInputType.number,
// //                       textAlign: TextAlign.center,
// //                       maxLength: 1,
// //                       onChanged: (value) => _onOtpTyping(value, index),
// //                       decoration: InputDecoration(
// //                         counterText: "",
// //                         filled: true,
// //                         fillColor: Colors.white,
// //                         border: OutlineInputBorder(
// //                           borderRadius: BorderRadius.circular(12),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 35),

// //               SizedBox(
// //                 width: double.infinity,
// //                 height: 50,
// //                 child: ElevatedButton(
// //                   style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.green.shade700,
// //                       shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(12))),
// //                   onPressed: () {
// //                     String otp = getOtp();

// //                     if (otp.length != 6) {
// //                       ScaffoldMessenger.of(context).showSnackBar(
// //                         const SnackBar(
// //                           content: Text("Please enter a valid 6-digit OTP"),
// //                         ),
// //                       );
// //                       return;
// //                     }

// //                     // Navigate to WipePage (Correct flow)
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(
// //                         builder: (_) => const WipePage(),
// //                       ),
// //                     );
// //                   },
// //                   child: const Text(
// //                     "Verify Account",
// //                     style: TextStyle(fontSize: 18, color: Colors.white),
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 20),

// //               TextButton(
// //                 onPressed: () {},
// //                 child: const Text(
// //                   "Resend Code",
// //                   style: TextStyle(color: Colors.blue),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:http/http.dart' as http;

// // import 'wipe.dart';
// // import 'dashboard.dart';

// // class OTPVerificationPage extends StatefulWidget {
// //   final String email;
// //   final String flowType; // "login" or "signup"

// //   const OTPVerificationPage({
// //     super.key,
// //     required this.email,
// //     required this.flowType,
// //   });

// //   @override
// //   State<OTPVerificationPage> createState() => _OTPVerificationPageState();
// // }

// // class _OTPVerificationPageState extends State<OTPVerificationPage> {
// //   final List<TextEditingController> controllers =
// //       List.generate(6, (_) => TextEditingController());
// //   final List<FocusNode> focusNodes =
// //       List.generate(6, (_) => FocusNode());

// //   bool loading = false;

// //   void _onOtpTyping(String value, int index) {
// //     if (value.isNotEmpty && index < 5) {
// //       FocusScope.of(context).requestFocus(focusNodes[index + 1]);
// //     }
// //   }

// //   String getOtp() {
// //     return controllers.map((c) => c.text).join();
// //   }

// //   Future<void> verifyOtp() async {
// //     final otp = getOtp();

// //     if (otp.length != 6) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text("Enter a valid 6-digit OTP")),
// //       );
// //       return;
// //     }

// //     setState(() => loading = true);

// //     final url = Uri.parse(
// //       "https://auth.bharatwipe.online/codewipe/auth/verify-otp",
// //     );

// //     try {
// //       final response = await http.post(
// //         url,
// //         headers: {"Content-Type": "application/json"},
// //         body: jsonEncode({
// //           "email": widget.email,
// //           "otp": otp,
// //         }),
// //       );

// //       setState(() => loading = false);

// //       if (response.statusCode == 200) {
// //         // SUCCESS
// //         if (widget.flowType == "login") {
// //           // 🔥 Move to dashboard
// //           Navigator.pushAndRemoveUntil(
// //             context,
// //             MaterialPageRoute(builder: (_) => const DashboardPage()),
// //             (route) => false,
// //           );
// //         } else {
// //           // 🔥 Signup flow → Go to wipe page
// //           Navigator.pushAndRemoveUntil(
// //             context,
// //             MaterialPageRoute(builder: (_) => const WipePage()),
// //             (route) => false,
// //           );
// //         }
// //       } else {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(content: Text("OTP Failed: ${response.body}")),
// //         );
// //       }
// //     } catch (e) {
// //       setState(() => loading = false);
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text("Error: $e")),
// //       );
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xffe1f3e9),
// //       body: SafeArea(
// //         child: Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 25),
// //           child: Column(
// //             children: [
// //               const SizedBox(height: 15),

// //               Align(
// //                 alignment: Alignment.topLeft,
// //                 child: IconButton(
// //                   icon: const Icon(Icons.arrow_back, size: 28),
// //                   onPressed: () => Navigator.pop(context),
// //                 ),
// //               ),

// //               const SizedBox(height: 10),

// //               Center(
// //                 child: Image.asset(
// //                   "assets/images/1.png",
// //                   width: 160,
// //                 ),
// //               ),

// //               const SizedBox(height: 20),

// //               const Text(
// //                 "OTP Verification",
// //                 style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
// //               ),

// //               const SizedBox(height: 10),

// //               Text(
// //                 "Enter the 6-digit code sent to ${widget.email}",
// //                 style: const TextStyle(fontSize: 14),
// //               ),

// //               const SizedBox(height: 35),

// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //                 children: List.generate(
// //                   6,
// //                   (index) => SizedBox(
// //                     width: 45,
// //                     child: TextField(
// //                       controller: controllers[index],
// //                       focusNode: focusNodes[index],
// //                       keyboardType: TextInputType.number,
// //                       textAlign: TextAlign.center,
// //                       maxLength: 1,
// //                       onChanged: (value) => _onOtpTyping(value, index),
// //                       decoration: InputDecoration(
// //                         counterText: "",
// //                         filled: true,
// //                         fillColor: Colors.white,
// //                         border: OutlineInputBorder(
// //                           borderRadius: BorderRadius.circular(12),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 35),

// //               SizedBox(
// //                 width: double.infinity,
// //                 height: 50,
// //                 child: ElevatedButton(
// //                   style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.green.shade700,
// //                       shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(12))),
// //                   onPressed: loading ? null : verifyOtp,
// //                   child: loading
// //                       ? const CircularProgressIndicator(color: Colors.white)
// //                       : const Text("Verify Account",
// //                           style:
// //                               TextStyle(fontSize: 18, color: Colors.white)),
// //                 ),
// //               ),

// //               const SizedBox(height: 20),

// //               TextButton(
// //                 onPressed: () {},
// //                 child: const Text("Resend Code",
// //                     style: TextStyle(color: Colors.blue)),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'global_user.dart';
// import 'fingerprint_setup.dart';

// import 'wipe.dart';
// import 'dashboard.dart';


// class OTPVerificationPage extends StatefulWidget {
//   final String email;
//   final String password;
//   final bool isSignup; // true = signup OTP, false = login OTP

//   const OTPVerificationPage({
//     super.key,
//     required this.email,
//     required this.password,
//     required this.isSignup,
//   });

//   @override
//   State<OTPVerificationPage> createState() => _OTPVerificationPageState();
// }

// class _OTPVerificationPageState extends State<OTPVerificationPage> {
//   final List<TextEditingController> controllers =
//       List.generate(6, (_) => TextEditingController());
//   final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

//   void _onOtpTyping(String value, int index) {
//     if (value.isNotEmpty && index < 5) {
//       FocusScope.of(context).requestFocus(focusNodes[index + 1]);
//     }
//   }

//   String getOtp() => controllers.map((c) => c.text).join();

//   // ---------------------------
//   // UNIVERSAL OTP VERIFICATION
//   // ---------------------------
//   // Future<void> verifyOtp() async {
//   //   String otp = getOtp();

//   //   if (otp.length != 6) {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       const SnackBar(content: Text("Enter a valid 6-digit OTP")),
//   //     );
//   //     return;
//   //   }

//   //   try {
//   //     http.Response response;

//   //     if (widget.isSignup) {
//   //       // CALL SIGNUP OTP API
//   //       response = await http.post(
//   //         Uri.parse("https://auth.bharatwipe.online/codewipe/auth/verify-signup"),
//   //         headers: {"Content-Type": "application/json"},
//   //         body: jsonEncode({
//   //           "email": widget.email,
//   //           "otp": otp,
//   //         }),
//   //       );
//   //     } else {
//   //       // CALL LOGIN OTP API
//   //       response = await http.post(
//   //         Uri.parse("https://auth.bharatwipe.online/codewipe/auth/login"),
//   //         headers: {"Content-Type": "application/json"},
//   //         body: jsonEncode({
//   //           "email": widget.email,
//   //           "password": widget.password,
//   //           "otp": otp,
//   //         }),
//   //       );
//   //     }

//   //     // if (response.statusCode == 200) {
//   //     //     GlobalUser.username = widget.email;
//   //     //     print("Logged in as: ${GlobalUser.username}");
//   //     //   // SUCCESSssq
//   //     //   if (widget.isSignup) {
//   //     //     Navigator.pushReplacement(
//   //     //       context,
//   //     //       MaterialPageRoute(builder: (_) => const WipePage()),
//   //     //     );
//   //     //   } else {
//   //     //     Navigator.pushReplacement(
//   //     //       context,
//   //     //       MaterialPageRoute(builder: (_) => const DashboardPage()),
//   //     //     );
//   //     //   }
//   //     // }
//   //     if (response.statusCode == 200) {
//   //       GlobalUser.username = widget.email;
//   //       print("Logged in as: ${GlobalUser.username}");

//   //       // ➜ GO TO FINGERPRINT SETUP FIRST
//   //       Navigator.pushReplacement(
//   //         context,
//   //         MaterialPageRoute(builder: (_) => FingerprintSetupPage()),
//   //       );
//   //     }
//   //     else {
//   //       ScaffoldMessenger.of(context).showSnackBar(
//   //         SnackBar(content: Text("OTP failed: ${response.body}")),
//   //       );
//   //     }
//   //   } catch (e) {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(content: Text("Error: $e")),
//   //     );
//   //   }
//   // }
//   Future<void> verifyOtp() async {
//   String otp = getOtp();

//   if (otp.length != 6) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Enter a valid 6-digit OTP")),
//     );
//     return;
//   }

//   try {
//     http.Response response;

//     if (widget.isSignup) {
//       // SIGNUP VERIFICATION
//       response = await http.post(
//         Uri.parse("https://auth.bharatwipe.online/codewipe/auth/verify-signup"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "email": widget.email,
//           "otp": otp,
//         }),
//       );
//     } else {
//       // LOGIN VERIFICATION
//       response = await http.post(
//         Uri.parse("https://auth.bharatwipe.online/codewipe/auth/login"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "email": widget.email,
//           "password": widget.password,
//           "otp": otp,
//         }),
//       );
//     }

//     if (response.statusCode == 200) {
//       // Save username globally
//       GlobalUser.username = widget.email;

//       // 🔥 Move to FINGERPRINT PAGE
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => FingerprintSetupPage(
//             redirectToPage: widget.isSignup ? "wipe" : "dashboard",
//           ),
//         ),
//       );
//     } 
//     else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("OTP failed: ${response.body}")),
//       );
//     }

//   } catch (e) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Error: $e")),
//     );
//   }
// }


//   // UI BELOW
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffe1f3e9),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 25),
//           child: Column(
//             children: [
//               const SizedBox(height: 10),

//               Align(
//                 alignment: Alignment.topLeft,
//                 child: IconButton(
//                   icon: const Icon(Icons.arrow_back, size: 28),
//                   onPressed: () => Navigator.pop(context),
//                 ),
//               ),

//               const SizedBox(height: 10),

//               Image.asset("assets/images/1.png", width: 150),

//               const SizedBox(height: 20),

//               Text(
//                 widget.isSignup
//                     ? "Verify Your Account"
//                     : "Verify Login",
//                 style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
//               ),

//               const SizedBox(height: 10),
//               Text(
//                 "Enter the 6-digit OTP sent to ${widget.email}",
//                 textAlign: TextAlign.center,
//               ),

//               const SizedBox(height: 30),

//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: List.generate(
//                   6,
//                   (index) => SizedBox(
//                     width: 45,
//                     child: TextField(
//                       controller: controllers[index],
//                       focusNode: focusNodes[index],
//                       keyboardType: TextInputType.number,
//                       textAlign: TextAlign.center,
//                       maxLength: 1,
//                       onChanged: (value) => _onOtpTyping(value, index),
//                       decoration: InputDecoration(
//                         counterText: "",
//                         filled: true,
//                         fillColor: Colors.white,
//                         border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12)),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 30),

//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green.shade700,
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12)),
//                   ),
//                   onPressed: verifyOtp,
//                   child: const Text(
//                     "Verify OTP",
//                     style: TextStyle(fontSize: 18, color: Colors.white),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               TextButton(
//                 onPressed: () {},
//                 child: const Text("Resend Code"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

import 'global_user.dart';
import 'fingerprint_setup.dart';
import 'linux_passkey_page.dart';
import 'wipe.dart';
import 'dashboard.dart';

class OTPVerificationPage extends StatefulWidget {
  final String email;
  final String password;
  final bool isSignup; // true = signup, false = login

  const OTPVerificationPage({
    super.key,
    required this.email,
    required this.password,
    required this.isSignup,
  });

  @override
  State<OTPVerificationPage> createState() => _OTPVerificationPageState();
}

class _OTPVerificationPageState extends State<OTPVerificationPage> {
  final List<TextEditingController> controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

  void _onOtpTyping(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      FocusScope.of(context).requestFocus(focusNodes[index + 1]);
    }
  }

  String getOtp() => controllers.map((c) => c.text).join();

  // ============================================================
  //                   VERIFY OTP + PLATFORM REDIRECT
  // ============================================================
  Future<void> verifyOtp() async {
    String otp = getOtp();

    if (otp.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter a valid 6-digit OTP")),
      );
      return;
    }

    try {
      http.Response response;

      // API CALL
      if (widget.isSignup) {
        response = await http.post(
          Uri.parse("https://auth.bharatwipe.online/codewipe/auth/verify-signup"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "email": widget.email,
            "otp": otp,
          }),
        );
      } else {
        response = await http.post(
          Uri.parse("https://auth.bharatwipe.online/codewipe/auth/login"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "email": widget.email,
            "password": widget.password,
            "otp": otp,
          }),
        );
      }

      // If OTP incorrect
      if (response.statusCode != 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("OTP failed: ${response.body}")),
        );
        return;
      }

      // SAVE EMAIL GLOBALLY
      GlobalUser.username = widget.email;

      // ======================================================
      //               PLATFORM CHECK STARTS HERE
      // ======================================================

      if (Platform.isAndroid) {
        // 👉 ANDROID → Go to Fingerprint Setup
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => FingerprintSetupPage(
              redirectToPage: widget.isSignup ? "wipe" : "dashboard",
            ),
          ),
        );
      } 
      else if (Platform.isLinux) {
        // 👉 LINUX → Go to Passkey Page
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => LinuxPasskeyPage(
              redirectToPage: widget.isSignup ? "wipe" : "dashboard",
            ),
          ),
        );
      } 
      else {
        // fallback for other platforms
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => widget.isSignup ? const WipePage() : const DashboardPage(),
          ),
        );
      }

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  // ================== UI ==================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe1f3e9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, size: 28),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(height: 10),
              Image.asset("assets/images/1.png", width: 150),
              const SizedBox(height: 20),

              Text(
                widget.isSignup ? "Verify Your Account" : "Verify Login",
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Text(
                "Enter the 6-digit OTP sent to ${widget.email}",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  6,
                  (index) => SizedBox(
                    width: 45,
                    child: TextField(
                      controller: controllers[index],
                      focusNode: focusNodes[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      onChanged: (value) => _onOtpTyping(value, index),
                      decoration: InputDecoration(
                        counterText: "",
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: verifyOtp,
                  child: const Text(
                    "Verify OTP",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {},
                child: const Text("Resend Code"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
