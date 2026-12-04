import 'package:flutter/material.dart';

class AppTheme {
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF2196F3),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF64B5F6),
    onSecondary: Color(0xFF071A2F),
    surface: Color(0xFF0D2438),
    onSurface: Color(0xFFFFFFFF),
    error: Color(0xFFCF6679),
    onError: Color(0xFF000000),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: darkColorScheme,

    scaffoldBackgroundColor: const Color(0xFF071A2F),
    cardColor: const Color(0xFF0D2438),
    dividerColor: const Color(0xFF25445D),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF071A2F),
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),

    sliderTheme: const SliderThemeData(
      activeTrackColor: Color(0xFF2196F3),
      inactiveTrackColor: Color(0xFF25445D),
      thumbColor: Color(0xFF2196F3),
      overlayColor: Color(0x332196F3),
    ),
  );
}
