import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTheme {
  static Color lightBackgroundColor = const Color(0xfff2f2f2);
  static Color lightPrimaryColor = const Color(0xfff2f2f2);
  static Color lightAccentColor = const Color(0xFF2ECC71); // Emerald Green

  static Color darkBackgroundColor = const Color(0xFF1A2127);
  static Color darkPrimaryColor = const Color(0xFF1A2127);
  static Color darkAccentColor = const Color(0xFF2ECC71); // Same as light

  // Surface colors
  static Color lightSurfaceColor = Colors.white;
  static Color darkSurfaceColor = const Color(0xFF2C2C2C);

  // Text colors
  static Color lightPrimaryTextColor = Colors.black;
  static Color darkPrimaryTextColor = Colors.white;

  static Color lightSecondaryTextColor = const Color(0xFF666666);
  static Color darkSecondaryTextColor = const Color(0xFFCCCCCC);

  const AppTheme._();

  // TODO: Add missing `ThemeData` fields for fully comprehensive themes (e.g. all text sizes' colors)

  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: lightPrimaryColor,
    colorScheme: ColorScheme.light(
      primary: lightPrimaryColor,
      secondary: lightAccentColor, // This replaces accentColor
      surface: lightSurfaceColor,
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: lightPrimaryTextColor),
      bodyMedium: TextStyle(color: lightSecondaryTextColor),
    ),
    cardColor: darkPrimaryColor,
    snackBarTheme: SnackBarThemeData(
      backgroundColor: lightAccentColor.withGreen(180),
      contentTextStyle: TextStyle(color: Colors.white),
      actionTextColor: Colors.white,
    ),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: darkPrimaryColor,
    colorScheme: ColorScheme.dark(
      primary: darkPrimaryColor,
      secondary: darkAccentColor, // This replaces accentColor
      surface: darkSurfaceColor,
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: darkPrimaryTextColor),
      bodyMedium: TextStyle(color: darkSecondaryTextColor),
    ),
    cardColor: lightPrimaryColor,
    snackBarTheme: SnackBarThemeData(
      backgroundColor: darkAccentColor.withGreen(180),
      contentTextStyle: TextStyle(color: Colors.black),
      actionTextColor: Colors.black,
    ),
  );

  static Brightness get currentSystemBrightness =>
      PlatformDispatcher.instance.platformBrightness;

  static setStatusBarAndNavigationBarColor(ThemeMode themeMode) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: themeMode == ThemeMode.light
            ? Brightness.dark
            : Brightness.light,
        systemNavigationBarIconBrightness: themeMode == ThemeMode.light
            ? Brightness.dark
            : Brightness.light,
        systemNavigationBarColor: themeMode == ThemeMode.light
            ? lightBackgroundColor
            : darkBackgroundColor,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
    );
  }
}
