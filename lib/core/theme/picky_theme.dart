
import 'package:flutter/material.dart';

class PickyColors {
  static const background = Color(0xFF211632);
  static const surface = Color(0xFF38264D);
  static const yellow = Color(0xFFFFDF45);
  static const lavender = Color(0xFFD6B8FF);
  static const pink = Color(0xFFFFA9CE);
  static const mint = Color(0xFF9CEBD0);
  static const orange = Color(0xFFFFB36B);
  static const blue = Color(0xFF9BC9FF);
}

class PickyTheme {
  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: PickyColors.background,
      colorScheme: const ColorScheme.dark(
        primary: PickyColors.yellow,
        surface: PickyColors.surface,
      ),
      useMaterial3: true,
    );
  }
}
