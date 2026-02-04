import 'package:flutter/material.dart';
import 'package:landit/core/theme/app_font_family.dart';

class AppTextTheme {
  const AppTextTheme._();

  static const fontFamily = AppFontFamily.satoshi;

  static TextTheme from(ColorScheme c) {
    return TextTheme(
      //* Title
      headlineLarge: TextStyle(
        fontSize: 30,
        height: 38 / 30,
        fontWeight: FontWeight.bold,
        letterSpacing: 0,
        color: c.onPrimary,
      ),
      headlineMedium: TextStyle(
        fontSize: 32,
        height: 28 / 22,
        fontWeight: FontWeight.bold,
        letterSpacing: 0,
        color: c.onPrimary,
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        height: 28 / 22,
        fontWeight: FontWeight.bold,
        letterSpacing: 0,
        color: c.onPrimary,
      ),

      titleLarge: TextStyle(
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.bold,
        letterSpacing: 0,
        color: c.onPrimary,
      ),
      titleMedium: TextStyle(
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
        color: c.onPrimary,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        height: 24 / 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
        color: c.onPrimary,
      ),

      //* Body
      bodyLarge: TextStyle(
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
        color: c.onPrimary,
      ),

      bodyMedium: TextStyle(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
        color: c.onPrimary,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        height: 20 / 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
        color: c.onPrimary,
      ),

      //* Label
      // labelLarge: TextStyle(
      //   fontSize: 20,
      //   height: 24 / 20,
      //   fontWeight: FontWeight.w400,
      //   letterSpacing: 0.1,
      //   color: c.outline,
      // ),
      // labelMedium: TextStyle(
      //   fontSize: 16,
      //   height: 20 / 16,
      //   fontWeight: FontWeight.w400,
      //   letterSpacing: 0.5,
      //   color: c.outline,
      // ),
      // labelSmall: TextStyle(
      //   fontSize: 14,
      //   height: 20 / 14,
      //   fontWeight: FontWeight.w400,
      //   letterSpacing: 0.5,
      //   color: c.outline,
      // ),
    );
  }
}
