import 'package:flutter/material.dart';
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
