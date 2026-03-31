import 'package:flutter/cupertino.dart';

class AppColors {
  static const Color background = Color(0xFF0D0F12);
  static const Color surface = Color(0xFF1B1E23);
  static const Color secondarySurface = Color(0xFF2C3138);
  static const Color accent = Color(0xFFFFB020);
  static const Color secondaryAccent = Color(0xFF3A8DFF);
  static const Color text = Color(0xFFD1D5DB);
  static const Color textDim = Color(0xFF8E8E93);
}

class AppTheme {
  static CupertinoThemeData get theme {
    return const CupertinoThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.accent,
      scaffoldBackgroundColor: AppColors.background,
      barBackgroundColor: AppColors.surface,
      textTheme: CupertinoTextThemeData(
        primaryColor: AppColors.text,
        textStyle: TextStyle(color: AppColors.text, fontFamily: 'CupertinoSystemDisplay'),
      ),
    );
  }
}
