import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFF0B1020);
  static const bg2 = Color(0xFF111831);
  static const card = Color(0x0AFFFFFF);
  static const border = Color(0x17FFFFFF);
  static const text = Color(0xFFE6E9F2);
  static const muted = Color(0xFF9AA3BD);
  static const accent = Color(0xFF4FD1C5);
  static const accent2 = Color(0xFF7C83FF);
}

const mono = TextStyle(fontFamily: 'monospace', color: AppColors.accent);

ThemeData buildTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.accent2,
      surface: AppColors.bg2,
    ),
    textTheme: base.textTheme.apply(bodyColor: AppColors.text, displayColor: AppColors.text),
  );
}
