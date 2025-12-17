import os

# ======================
# Directory Structure
# ======================
directories = [
    "lib/l10n",
    "lib/widgets"
]

# ======================
# Files With Updated Content
# ======================
files = {
    # 1. l10n.yaml config
    "l10n.yaml": """arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
""",

    # 2. Language Selector Widget
    "lib/widgets/language_selector.dart": """import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.language, color: Colors.black),
      onSelected: (String code) {
        Provider.of<AppLanguage>(context, listen: false).changeLanguage(code);
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'en', child: Text("English")),
        const PopupMenuItem(value: 'hi', child: Text("हिन्दी (Hindi)")),
        const PopupMenuItem(value: 'ta', child: Text("தமிழ் (Tamil)")),
      ],
    );
  }
}
""",

    # ======================
    # English ARB (Updated)
    # ======================
    "lib/l10n/app_en.arb": """{
  "@@locale": "en",

  "bharatWipe": "BharatWipe",

  "welcomeBack": "Welcome Back!",
  "emailPhone": "Email / Phone",
  "enterEmailOrPhone": "Enter your email or phone",

  "password": "Password",
  "enterPassword": "Enter your password",

  "forgotPassword": "Forgot Password?",
  "login": "Log In",

  "dontHaveAccount": "Don't have an account?",
  "signup": "Sign Up",

  "createYourAccount": "Create Your Account",

  "fullName": "Full Name",
  "enterYourName": "Enter your name",

  "email": "Email",
  "enterEmail": "Enter email",

  "phoneNumber": "Phone Number",
  "enterPhoneNumber": "Enter phone number",

  "passwordLabel": "Password",
  "createPassword": "Create password",
  "confirmPassword": "Confirm password",

  "register": "Register",

  "verifyYourAccount": "Verify Your Account",
  "enterOtpSentTo": "Enter the 6-digit OTP sent to",
  "verifyOtp": "Verify OTP",
  "resendCode": "Resend code",

  "waitingForFingerprint": "Waiting for fingerprint",

  "totalDevicesWiped": "Total devices wiped",
  "certificateGenerated": "Certificate generated",
  "verifiedCertificate": "Verified certificate",

  "recentWipeStatus": "Recent Wipe Status",
  "wipeSuccessful": "Wipe Successful",

  "deviceName": "Device name",

  "selectAlgorithm": "Select algorithm",

  "tapToSelectFolder": "Tap to select a folder (HDD/SSD/USB/Mobile)",

  "selectDisk": "Select Disk",

  "pendrive": "Pendrive",
  "memoryCard": "Memory card",
  "externalHDD": "External HDD",

  "start": "Start",

  "deviceNameOrSerial": "Device name / Serial number",

  "downloadCertificate": "Download certificate",
  "uploadCertificate": "Upload certificate",

  "verifyingCertificate": "Verifying certificate",
  "waitingForCertificateUpload": "Waiting for the certificate upload",
  "verified": "Verified",

  "certificateIntegrity": "Certificate Integrity",
  "databaseMatch": "Database match",
  "blockchainMatch": "Blockchain match"
}""",

    # ======================
    # Hindi ARB (Updated)
    # ======================
    "lib/l10n/app_hi.arb": """{
  "@@locale": "hi",

  "bharatWipe": "भारतवाइप",

  "welcomeBack": "वापसी पर स्वागत है!",
  "emailPhone": "ईमेल / फोन",
  "enterEmailOrPhone": "अपना ईमेल या फ़ोन नंबर दर्ज करें",

  "password": "पासवर्ड",
  "enterPassword": "अपना पासवर्ड दर्ज करें",

  "forgotPassword": "पासवर्ड भूल गए?",
  "login": "लॉग इन",

  "dontHaveAccount": "क्या आपका खाता नहीं है?",
  "signup": "साइन अप करें",

  "createYourAccount": "अपना खाता बनाएं",

  "fullName": "पूरा नाम",
  "enterYourName": "अपना नाम दर्ज करें",

  "email": "ईमेल",
  "enterEmail": "ईमेल दर्ज करें",

  "phoneNumber": "फ़ोन नंबर",
  "enterPhoneNumber": "फ़ोन नंबर दर्ज करें",

  "passwordLabel": "पासवर्ड",
  "createPassword": "पासवर्ड बनाएं",
  "confirmPassword": "पासवर्ड की पुष्टि करें",

  "register": "पंजीकरण करें",

  "verifyYourAccount": "अपने खाते को सत्यापित करें",
  "enterOtpSentTo": "आपको भेजा गया 6 अंकों का OTP दर्ज करें",
  "verifyOtp": "OTP सत्यापित करें",
  "resendCode": "कोड पुनः भेजें",

  "waitingForFingerprint": "फिंगरप्रिंट की प्रतीक्षा हो रही है",

  "totalDevicesWiped": "कुल डिवाइस मिटाए गए",
  "certificateGenerated": "प्रमाणपत्र उत्पन्न हुआ",
  "verifiedCertificate": "सत्यापित प्रमाणपत्र",

  "recentWipeStatus": "हाल की वाइप स्थिति",
  "wipeSuccessful": "वाइप सफल रहा",

  "deviceName": "डिवाइस का नाम",

  "selectAlgorithm": "एल्गोरिदम चुनें",

  "tapToSelectFolder": "फ़ोल्डर चुनने के लिए टैप करें (HDD/SSD/USB/Mobile)",

  "selectDisk": "डिस्क चुनें",

  "pendrive": "पेनड्राइव",
  "memoryCard": "मेमोरी कार्ड",
  "externalHDD": "बाहरी HDD",

  "start": "शुरू करें",

  "deviceNameOrSerial": "डिवाइस नाम / सीरियल नंबर",

  "downloadCertificate": "प्रमाणपत्र डाउनलोड करें",
  "uploadCertificate": "प्रमाणपत्र अपलोड करें",

  "verifyingCertificate": "प्रमाणपत्र सत्यापित किया जा रहा है",
  "waitingForCertificateUpload": "प्रमाणपत्र अपलोड होने की प्रतीक्षा",
  "verified": "सत्यापित",

  "certificateIntegrity": "प्रमाणपत्र अखंडता",
  "databaseMatch": "डेटाबेस मिलान",
  "blockchainMatch": "ब्लॉकचेन मिलान"
}""",

    # ======================
    # Tamil ARB (Updated)
    # ======================
    "lib/l10n/app_ta.arb": """{
  "@@locale": "ta",

  "bharatWipe": "பாரத் வைப்பு",

  "welcomeBack": "மீண்டும் வருக!",
  "emailPhone": "மின்னஞ்சல் / தொலைபேசி",
  "enterEmailOrPhone": "உங்கள் மின்னஞ்சல் அல்லது தொலைபேசி எண்ணை உள்ளிடவும்",

  "password": "கடவுச்சொல்",
  "enterPassword": "உங்கள் கடவுச்சொல்லை உள்ளிடவும்",

  "forgotPassword": "கடவுச்சொல்லை மறந்துவிட்டீர்களா?",
  "login": "உள்நுழைய",

  "dontHaveAccount": "உங்களிடம் கணக்கு இல்லையா?",
  "signup": "பதிவு செய்யவும்",

  "createYourAccount": "உங்கள் கணக்கை உருவாக்கவும்",

  "fullName": "முழுப் பெயர்",
  "enterYourName": "உங்கள் பெயரை உள்ளிடவும்",

  "email": "மின்னஞ்சல்",
  "enterEmail": "மின்னஞ்சலை உள்ளிடவும்",

  "phoneNumber": "தொலைபேசி எண்",
  "enterPhoneNumber": "தொலைபேசி எண்ணை உள்ளிடவும்",

  "passwordLabel": "கடவுச்சொல்",
  "createPassword": "கடவுச்சொல்லை உருவாக்கவும்",
  "confirmPassword": "கடவுச்சொல்லை உறுதிப்படுத்தவும்",

  "register": "பதிவு",

  "verifyYourAccount": "உங்கள் கணக்கை சரிபார்க்கவும்",
  "enterOtpSentTo": "உங்களுக்கு அனுப்பப்பட்ட 6 இலக்க OTP-ஐ உள்ளிடவும்",
  "verifyOtp": "OTP சரிபார்க்கவும்",
  "resendCode": "குறியீட்டை மீண்டும் அனுப்பவும்",

  "waitingForFingerprint": "விரல்முத்திரைக்காக காத்திருக்கிறது",

  "totalDevicesWiped": "இறுவட்டு நீக்கம் செய்யப்பட்ட மொத்த சாதனங்கள்",
  "certificateGenerated": "சான்றிதழ் உருவாக்கப்பட்டது",
  "verifiedCertificate": "சரிபார்க்கப்பட்ட சான்றிதழ்",

  "recentWipeStatus": "அண்மையில் நீக்கப்பட்ட நிலை",
  "wipeSuccessful": "நீக்கம் வெற்றிகரமாக முடிந்தது",

  "deviceName": "சாதனத்தின் பெயர்",

  "selectAlgorithm": "அல்கோரிதத்தைத் தேர்ந்தெடுக்கவும்",

  "tapToSelectFolder": "கோப்புறையைத் தேர்வுசெய்ய தட்டவும் (HDD/SSD/USB/Mobile)",

  "selectDisk": "டிஸ்க்கைத் தேர்ந்தெடுக்கவும்",

  "pendrive": "பென்டிரைவு",
  "memoryCard": "மெமரி கார்ட்",
  "externalHDD": "வெளிப்புற HDD",

  "start": "தொடங்கு",

  "deviceNameOrSerial": "சாதனப் பெயர் / தொடர் எண்",

  "downloadCertificate": "சான்றிதழை பதிவிறக்கவும்",
  "uploadCertificate": "சான்றிதழை பதிவேற்றவும்",

  "verifyingCertificate": "சான்றிதழ் சரிபார்க்கப்படுகிறது",
  "waitingForCertificateUpload": "சான்றிதழ் பதிவேற்றத்திற்காக காத்திருக்கிறது",
  "verified": "சரிபார்க்கப்பட்டது",

  "certificateIntegrity": "சான்றிதழ் ஒருமைப்பாடு",
  "databaseMatch": "தரவுத்தளத்தில் பொருந்தியது",
  "blockchainMatch": "ப்ளாக்செயினில் பொருந்தியது"
}"""
}

# ======================
# Create all files
# ======================
def create_files():
    for dir_path in directories:
        if not os.path.exists(dir_path):
            os.makedirs(dir_path)
            print(f"📁 Created directory: {dir_path}")

    for file_path, content in files.items():
        with open(file_path, "w", encoding="utf-8") as f:
            f.write(content)
        print(f"📄 Created file: {file_path}")

if __name__ == "__main__":
    create_files()
    print("\n✅ All ARB language files created successfully!")
    print("👉 Next Step: Run  flutter gen-l10n")
