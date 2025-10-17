import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppConstants {
  // static const Color primaryColor = Color(0xFF0E0628);
  static const Color primaryColor = Colors.black;
  static const Color secondaryColor = Colors.white;
  static const Color bgColor = Color.fromARGB(255, 11, 152, 39);
  static const Color appColor = Color.fromARGB(255, 237, 126, 181);
  static const Color btncolor = Color.fromARGB(255, 50, 101, 230);
  static const Color btn2color = Color.fromARGB(255, 24, 60, 71);

  // Other colors
  static const Color greyLight = Color(0xFFF5F5F5);
  static const Color greyColor = Color.fromARGB(255, 227, 227, 227);
  static const Color greydark = Color.fromARGB(255, 124, 124, 124);
  static const Color errorColor = Colors.red;
  static const Color successColor = Colors.green;

  // <-- Light Theme Colors -->
  static const Color lightThemeBgColor = Color(0xFFFFFFFF);
  static const Color lightThemeTextColor = Color(0xFF4d4c53);

  // <-- Dark Theme Colors -->
  static const Color darkThemeBgColor = Colors.black;
  static const Color darkThemeTextColor = Color(0xFFFFFFFF);
}

// <-- Get system overlay theme style -->
SystemUiOverlayStyle getSystemOverlayStyle(bool isDarkMode) {
  // Get brightness for Android
  final Brightness brightness = isDarkMode ? Brightness.light : Brightness.dark;

  return SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    // iOS only
    statusBarBrightness: isDarkMode ? Brightness.dark : Brightness.light,
    // Android only
    statusBarIconBrightness: brightness,
    // Android only
    systemNavigationBarColor:
        isDarkMode ? Colors.black : const Color(0xFFf6f6f6),
    // Android only
    systemNavigationBarIconBrightness: brightness,
  );
}

// Other defaults
const double defaultPadding = 16.0;
const double defaultMargin = 16.0;
const double defaultRadius = 16.0;

/// Default Box Shadow
final List<BoxShadow> boxShadow = [
  BoxShadow(
    blurRadius: 10,
    spreadRadius: 0,
    offset: const Offset(0, 2),
    color: Colors.black.withOpacity(0.04),
  ),
];
