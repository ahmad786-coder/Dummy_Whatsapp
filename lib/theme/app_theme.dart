import 'package:flutter/material.dart';

/// WhatsApp-style colour palette (light + dark).
class WaColors {
  WaColors._();

  static const Color teal = Color(0xFF008069);
  static const Color darkTeal = Color(0xFF075E54);
  static const Color green = Color(0xFF25D366);
  static const Color badgeGreen = Color(0xFF25D366);
  static const Color readBlue = Color(0xFF53BDEB);

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color appBar(BuildContext context) =>
      isDark(context) ? const Color(0xFF1F2C34) : Colors.white;

  static Color scaffold(BuildContext context) =>
      isDark(context) ? const Color(0xFF0B141A) : Colors.white;

  static Color chatBackground(BuildContext context) =>
      isDark(context) ? const Color(0xFF0B141A) : const Color(0xFFECE5DD);

  static Color sentBubble(BuildContext context) =>
      isDark(context) ? const Color(0xFF005C4B) : const Color(0xFFD9FDD3);

  static Color receivedBubble(BuildContext context) =>
      isDark(context) ? const Color(0xFF1F2C34) : Colors.white;

  static Color primaryText(BuildContext context) =>
      isDark(context) ? const Color(0xFFE9EDEF) : const Color(0xFF111B21);

  static Color secondaryText(BuildContext context) =>
      isDark(context) ? const Color(0xFF8696A0) : const Color(0xFF667781);

  static Color divider(BuildContext context) =>
      isDark(context) ? const Color(0xFF222D34) : const Color(0xFFE9EDEF);

  static Color searchField(BuildContext context) =>
      isDark(context) ? const Color(0xFF202C33) : const Color(0xFFF0F2F5);

  static Color chipSelected(BuildContext context) =>
      isDark(context) ? const Color(0xFF00A884) : const Color(0xFFD9FDD3);

  static Color chipUnselected(BuildContext context) =>
      isDark(context) ? const Color(0xFF202C33) : const Color(0xFFF0F2F5);

  static Color dateChip(BuildContext context) =>
      isDark(context) ? const Color(0xFF182229) : Colors.white;

  static Color encryptionChip(BuildContext context) =>
      isDark(context) ? const Color(0xFF182229) : const Color(0xFFFDF3C6);
}

ThemeData buildLightTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: WaColors.teal,
    brightness: Brightness.light,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Color(0xFF111B21),
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFD9FDD3),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: WaColors.green,
      foregroundColor: Colors.white,
    ),
    dividerTheme: const DividerThemeData(
      color: Color(0xFFE9EDEF),
      thickness: 1,
      space: 1,
    ),
  );
}

ThemeData buildDarkTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: WaColors.teal,
    brightness: Brightness.dark,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: const Color(0xFF0B141A),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1F2C34),
      foregroundColor: Color(0xFFE9EDEF),
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: const Color(0xFF1F2C34),
      indicatorColor: const Color(0xFF005C4B),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFF00A884),
      foregroundColor: Colors.white,
    ),
    dividerTheme: const DividerThemeData(
      color: Color(0xFF222D34),
      thickness: 1,
      space: 1,
    ),
  );
}
