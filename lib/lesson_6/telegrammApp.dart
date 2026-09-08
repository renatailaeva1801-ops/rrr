import 'package:flutter/material.dart';
import 'package:flutter_lesson_2/lesson_6/homePage.dart';

class TelegrammApp extends StatefulWidget {
  const TelegrammApp({super.key});

  @override
  State<TelegrammApp> createState() => _TelegrammAppState();
}

class _TelegrammAppState extends State<TelegrammApp> {
  bool _isDarkMode = false;

  void _toggleTheme(bool value) {
    setState(() {
      _isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Telegram Drawer",

      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorSchemeSeed: const Color(0xFF2AABEE),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFF2AABEE),
      ),

      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,

      home: Homepage(isDarkMode: _isDarkMode, onThemeChanged: _toggleTheme),
    );
  }
}
