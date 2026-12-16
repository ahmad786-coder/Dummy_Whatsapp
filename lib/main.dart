import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

/// WhatsApp-style UI clone built with Flutter for learning purposes.
///
/// This app is NOT affiliated with WhatsApp LLC or Meta Platforms, Inc.
/// It never connects to WhatsApp servers — every chat, status and call
/// shown is local dummy data.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WhatsApp UI Clone',
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: _themeMode,
      home: HomeScreen(
        themeMode: _themeMode,
        onThemeModeChanged: (ThemeMode mode) =>
            setState(() => _themeMode = mode),
      ),
    );
  }
}
