import 'package:flutter/material.dart';

class AppColors {
  static const Color darkGray = Color(0xFF505050);
  static const Color lightGray = Color.fromARGB(150, 212, 212, 210);
  static const Color orange = Color(0xFFFF9500);
  static const Color eerieBlack = Color(0xFF1C1C1C);
  static const Color buttonText = Colors.white;

  static const Color background = Colors.black;
}

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    primaryColor: AppColors.orange,
    colorScheme: ColorScheme.dark(
      primary: AppColors.orange,
      secondary: AppColors.darkGray,
      surface: AppColors.eerieBlack,
    ),
  );
}
