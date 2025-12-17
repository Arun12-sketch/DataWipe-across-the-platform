
// import 'dart:io' show Platform;
// import 'package:flutter/material.dart';
// import 'package:flutter/foundation.dart';

// // AUTH PAGES
// import 'login.dart';
// import 'signup.dart';
// import 'otp_verification.dart';

// // DASHBOARD
// import 'dashboard.dart';

// // PLATFORM UI PAGES (WIPE)
// import 'android_ui.dart';
// import 'linux_ui.dart';

// // CERTIFICATE SYSTEM
// import 'certificate_generate_page.dart';
// import 'download_certificate_page.dart';
// import 'certificates_page.dart';
// import 'verify_certificate_page.dart';

// import 'chatbot.dart';

// void main() {
//   runApp(const CodeWipeApp());
// }

// class CodeWipeApp extends StatelessWidget {
//   const CodeWipeApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,

//       // FIRST SCREEN WHEN APP LAUNCHES
//       initialRoute: '/login',

//       routes: {
//         // AUTH
//         '/login': (_) => const LoginPage(),
//         '/signup': (_) => const SignupPage(),
//         // '/otp': (_) => const OTPVerificationPage(),

//         // MAIN APP DASHBOARD
//         '/dashboard': (_) => const DashboardPage(),

//         // WIPE PAGE (Platform Selected)
//         '/wipe': (_) => const PlatformChooser(),
//         //chatbot
//         '/chatbot': (context) => const ChatbotScreen(),

//         // CERTIFICATE PAGES
//         '/certificates': (_) => const CertificatesPage(),
//         '/generate_certificate': (_) => const GenerateCertificatePage(),
//         // '/download_certificate': (_) => const DownloadCertificatePage(),
//         '/verify': (_) => const VerifyCertificatePage(),
//       },
//     );
//   }
// }

// /// Chooses which wipe screen to load based on the device OS
// class PlatformChooser extends StatelessWidget {
//   const PlatformChooser({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // ANDROID
//     if (!kIsWeb && Platform.isAndroid) {
//       return const AndroidWipeScreen();
//     }

//     // LINUX
//     if (!kIsWeb && Platform.isLinux) {
//       return const MyAppLinux(); // Linux UI Screen
//     }

//     // UNSUPPORTED
//     return const Scaffold(
//       body: Center(
//         child: Text(
//           "Unsupported Platform",
//           style: TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// // }
// import 'dart:io' show Platform;
// import 'package:flutter/material.dart';
// import 'package:flutter/foundation.dart';
// import 'package:provider/provider.dart';

// // Localization
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'generated/l10n.dart';

// // AUTH PAGES
// import 'login.dart';
// import 'signup.dart';
// import 'otp_verification.dart';

// // DASHBOARD
// import 'dashboard.dart';

// // PLATFORM UI PAGES (WIPE)
// import 'android_ui.dart';
// import 'linux_ui.dart';

// // CERTIFICATE SYSTEM
// import 'certificate_generate_page.dart';
// import 'certificates_page.dart';
// import 'verify_certificate_page.dart';

// // CHATBOT
// import 'chatbot.dart';

// // Language Controller
// class AppLanguage extends ChangeNotifier {
//   Locale _locale = const Locale('en');

//   Locale get locale => _locale;

//   void changeLanguage(String code) {
//     _locale = Locale(code);
//     notifyListeners();
//   }
// }

// void main() {
//   runApp(
//     ChangeNotifierProvider(
//       create: (_) => AppLanguage(),
//       child: const CodeWipeApp(),
//     ),
//   );
// }

// class CodeWipeApp extends StatelessWidget {
//   const CodeWipeApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final appLanguage = Provider.of<AppLanguage>(context);

//     return MaterialApp(
//       debugShowCheckedModeBanner: false,

//       // Locale selection
//       locale: appLanguage.locale,

//       // Supported languages (EN, HI, TA)
//       supportedLocales: S.delegate.supportedLocales,

//       // Localization delegates
//       localizationsDelegates: const [
//         S.delegate,
//         GlobalMaterialLocalizations.delegate,
//         GlobalWidgetsLocalizations.delegate,
//         GlobalCupertinoLocalizations.delegate,
//       ],

//       initialRoute: '/login',

//       routes: {
//         '/login': (_) => const LoginPage(),
//         '/signup': (_) => const SignupPage(),
//         '/otp': (_) => const OTPVerificationPage(),

//         '/dashboard': (_) => const DashboardPage(),

//         '/wipe': (_) => const PlatformChooser(),

//         '/chatbot': (_) => const ChatbotScreen(),

//         '/certificates': (_) => const CertificatesPage(),
//         '/generate_certificate': (_) => const GenerateCertificatePage(),
//         '/verify': (_) => const VerifyCertificatePage(),
//       },
//     );
//   }
// }

// /// Chooses which wipe screen to load based on the device OS
// class PlatformChooser extends StatelessWidget {
//   const PlatformChooser({super.key});

//   @override
//   Widget build(BuildContext context) {
//     if (!kIsWeb && Platform.isAndroid) {
//       return const AndroidWipeScreen();
//     }

//     if (!kIsWeb && Platform.isLinux) {
//       return const MyAppLinux();
//     }

//     return const Scaffold(
//       body: Center(
//         child: Text(
//           "Unsupported Platform",
//           style: TextStyle(fontSize: 18),
//         ),
//       ),
//     );
//   }
// }

import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';

// Localization
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// AUTH PAGES
import 'login.dart';
import 'signup.dart';
import 'otp_verification.dart';

// DASHBOARD
import 'dashboard.dart';

// PLATFORM UI (Wipe)
import 'android_ui.dart';
import 'linux_ui.dart';

// CERTIFICATE SYSTEM
import 'certificates_page.dart';
import 'certificate_generate_page.dart';
import 'verify_certificate_page.dart';

// CHATBOT
import 'chatbot.dart';

/// LANGUAGE CONTROLLER
class AppLanguage extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  void changeLanguage(String code) {
    _locale = Locale(code);
    notifyListeners();
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppLanguage(),
      child: const CodeWipeApp(),
    ),
  );
}

class CodeWipeApp extends StatelessWidget {
  const CodeWipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<AppLanguage>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      locale: lang.locale,

      supportedLocales: AppLocalizations.supportedLocales,

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      initialRoute: '/login',

      routes: {
        '/login': (_) => const LoginPage(),
        '/signup': (_) => const SignupPage(),
        '/otp': (_) => const OTPVerificationPage(),

        '/dashboard': (_) => const DashboardPage(),
        '/wipe': (_) => const PlatformChooser(),

        '/certificates': (_) => const CertificatesPage(),
        '/generate_certificate': (_) => const GenerateCertificatePage(),
        '/verify': (_) => const VerifyCertificatePage(),

        '/chatbot': (_) => const ChatbotScreen(),
      },
    );
  }
}

class PlatformChooser extends StatelessWidget {
  const PlatformChooser({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    if (!kIsWeb && Platform.isAndroid) {
      return const AndroidWipeScreen();
    }

    if (!kIsWeb && Platform.isLinux) {
      return const MyAppLinux();
    }

    return Scaffold(
      body: Center(
        child: Text(
          t.unsupportedPlatform,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
