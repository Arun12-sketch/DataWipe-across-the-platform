// // import 'package:flutter/material.dart';
// // import 'otp_verification.dart';
// // import 'signup.dart';

// // class LoginPage extends StatefulWidget {
// //   const LoginPage({super.key});

// //   @override
// //   State<LoginPage> createState() => _LoginPageState();
// // }

// // class _LoginPageState extends State<LoginPage> {
// //   bool showPassword = false;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: SafeArea(
// //         child: Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 25),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               const SizedBox(height: 20),

// //               // Logo
// //               Center(
// //                 child: Image.asset(
// //                   "assets/images/1.png",
// //                   width: 160,
// //                 ),
// //               ),

// //               const SizedBox(height: 25),

// //               Center(
// //                 child: Text(
// //                   "Welcome Back!",
// //                   style: TextStyle(
// //                     fontSize: 26,
// //                     fontWeight: FontWeight.bold,
// //                     color: Colors.black87,
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 40),

// //               const Text("Email / Phone"),
// //               const SizedBox(height: 5),
// //               TextField(
// //                 decoration: InputDecoration(
// //                   hintText: "Enter your email or phone",
// //                   filled: true,
// //                   fillColor: Colors.grey.shade200,
// //                   border: OutlineInputBorder(
// //                     borderRadius: BorderRadius.circular(12),
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 20),

// //               const Text("Password"),
// //               const SizedBox(height: 5),
// //               TextField(
// //                 obscureText: !showPassword,
// //                 decoration: InputDecoration(
// //                   hintText: "Enter password",
// //                   filled: true,
// //                   fillColor: Colors.grey.shade200,
// //                   border: OutlineInputBorder(
// //                     borderRadius: BorderRadius.circular(12),
// //                   ),
// //                   suffixIcon: IconButton(
// //                     icon: Icon(
// //                       showPassword
// //                           ? Icons.visibility
// //                           : Icons.visibility_off,
// //                     ),
// //                     onPressed: () {
// //                       setState(() => showPassword = !showPassword);
// //                     },
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 10),

// //               Align(
// //                 alignment: Alignment.centerRight,
// //                 child: Text(
// //                   "Forgot Password?",
// //                   style: TextStyle(color: Colors.blue),
// //                 ),
// //               ),

// //               const SizedBox(height: 25),

// //               // Login → OTP Verification
// //               SizedBox(
// //                 width: double.infinity,
// //                 height: 50,
// //                 child: ElevatedButton(
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.green.shade700,
// //                     shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //                   ),
// //                   onPressed: () {
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(
// //                         builder: (_) => const OTPVerificationPage(),
// //                       ),
// //                     );
// //                   },
// //                   child: const Text(
// //                     "Log In",
// //                     style: TextStyle(fontSize: 18, color: Colors.white),
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 20),

// //               Row(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   const Text("Don't have an account?"),
// //                   TextButton(
// //                     onPressed: () {
// //                       Navigator.push(
// //                         context,
// //                         MaterialPageRoute(builder: (_) => const SignupPage()),
// //                       );
// //                     },
// //                     child: const Text("Sign Up"),
// //                   ),
// //                 ],
// //               ),
// //               // FOOTER
// //               const SizedBox(height: 40),

// //               Align(
// //                 alignment: Alignment.centerLeft,
// //                 child: Padding(
// //                   padding: EdgeInsets.only(left: 20), // adjust as needed
// //                   child: Image.asset(
// //                     "assets/images/footer.png",
// //                     width: 150,
// //                     opacity: AlwaysStoppedAnimation(0.5),
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 10),

// //               Align(
// //                 alignment: Alignment.centerLeft,
// //                 child: Padding(
// //                   padding: EdgeInsets.only(left: 20), // same alignment
// //                   child: Text(
// //                     "",
// //                     style: TextStyle(
// //                       fontSize: 16,
// //                       fontWeight: FontWeight.bold,
// //                     ),
// //                   ),
// //                 ),
// //               ),

// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// import 'otp_verification.dart';
// import 'signup.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   bool showPassword = false;

//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();

//   bool loading = false;

//   Future<void> loginUser() async {
//     final email = emailController.text.trim();
//     final password = passwordController.text.trim();

//     if (email.isEmpty || password.isEmpty) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(const SnackBar(content: Text("Enter email & password")));
//       return;
//     }

//     setState(() => loading = true);

//     final url = Uri.parse(
//         "https://auth.bharatwipe.online/codewipe/auth/login"
//     );

//     try {
//       final response = await http.post(
//         url,
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "email": email,
//           "password": password,
//         }),
//       );

//       setState(() => loading = false);

//       if (response.statusCode == 200) {
//         // Successful login
//         final data = jsonDecode(response.body);

//         // You can print or store token if needed
//         print("LOGIN SUCCESS: $data");

//         // Navigator.push(
//         //   context,
//         //   MaterialPageRoute(builder: (_) => OTPVerificationPage(email: email)),
//         // );
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => OTPVerificationPage(
//               email: emailController.text,
//               password: passwordController.text,
//               isSignup: false,   // LOGIN MODE
//             ),
//           ),
//         );

//       } else {
//         // Login failed
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Login failed: ${response.body}")),
//         );
//       }
//     } catch (e) {
//       setState(() => loading = false);
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 25),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 20),

//                 Center(
//                   child: Image.asset("assets/images/1.png", width: 160),
//                 ),

//                 const SizedBox(height: 25),

//                 Center(
//                   child: Text(
//                     "Welcome Back!",
//                     style: TextStyle(
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87),
//                   ),
//                 ),

//                 const SizedBox(height: 40),

//                 const Text("Email / Phone"),
//                 const SizedBox(height: 5),
//                 TextField(
//                   controller: emailController,
//                   decoration: InputDecoration(
//                     hintText: "Enter your email or phone",
//                     filled: true,
//                     fillColor: Colors.grey.shade200,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 const Text("Password"),
//                 const SizedBox(height: 5),
//                 TextField(
//                   controller: passwordController,
//                   obscureText: !showPassword,
//                   decoration: InputDecoration(
//                     hintText: "Enter password",
//                     filled: true,
//                     fillColor: Colors.grey.shade200,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     suffixIcon: IconButton(
//                       icon: Icon(
//                           showPassword ? Icons.visibility : Icons.visibility_off),
//                       onPressed: () {
//                         setState(() => showPassword = !showPassword);
//                       },
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 10),
//                 Align(
//                   alignment: Alignment.centerRight,
//                   child: Text(
//                     "Forgot Password?",
//                     style: TextStyle(color: Colors.blue),
//                   ),
//                 ),

//                 const SizedBox(height: 25),

//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green.shade700,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     onPressed: loading ? null : loginUser,
//                     child: loading
//                         ? const CircularProgressIndicator(color: Colors.white)
//                         : const Text("Log In",
//                             style:
//                                 TextStyle(fontSize: 18, color: Colors.white)),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Don't have an account?"),
//                     TextButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (_) => const SignupPage()),
//                         );
//                       },
//                       child: const Text("Sign Up"),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 40),

//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: Padding(
//                     padding: EdgeInsets.only(left: 20),
//                     child: Image.asset(
//                       "assets/images/footer.png",
//                       width: 150,
//                       opacity: AlwaysStoppedAnimation(0.5),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'otp_verification.dart';
import 'signup.dart';
import 'generated/app_localizations.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool showPassword = false;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool loading = false;

  Future<void> loginUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.enterEmailOrPhone)));
      return;
    }

    setState(() => loading = true);

    final url = Uri.parse(
        "https://auth.bharatwipe.online/codewipe/auth/login"
    );

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      setState(() => loading = false);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("LOGIN SUCCESS: $data");

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OTPVerificationPage(
              email: emailController.text,
              password: passwordController.text,
              isSignup: false,
            ),
          ),
        );

      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${AppLocalizations.of(context)!.login} failed: ${response.body}")),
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
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                Center(
                  child: Image.asset("assets/images/1.png", width: 160),
                ),

                const SizedBox(height: 25),

                Center(
                  child: Text(
                    t.welcomeBack,
                    style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  ),
                ),

                const SizedBox(height: 40),

                Text(t.emailPhone),
                const SizedBox(height: 5),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: t.enterEmailOrPhone,
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Text(t.password),
                const SizedBox(height: 5),
                TextField(
                  controller: passwordController,
                  obscureText: !showPassword,
                  decoration: InputDecoration(
                    hintText: t.enterPassword,
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                          showPassword ? Icons.visibility : Icons.visibility_off),
                      onPressed: () {
                        setState(() => showPassword = !showPassword);
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    t.forgotPassword,
                    style: const TextStyle(color: Colors.blue),
                  ),
                ),

                const SizedBox(height: 25),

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
                    onPressed: loading ? null : loginUser,
                    child: loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            t.login,
                            style:
                                const TextStyle(fontSize: 18, color: Colors.white),
                          ),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(t.dontHaveAccount),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const SignupPage()),
                        );
                      },
                      child: Text(t.signup),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Image.asset(
                      "assets/images/footer.png",
                      width: 150,
                      opacity: const AlwaysStoppedAnimation(0.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
