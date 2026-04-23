import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1E88E5);
  static const Color secondary = Color(0xFF42A5F5);
  static const Color background = Color(0xFFF5F7FA);
  static const Color text = Color(0xFF333333);
  static const Color white = Colors.white;
}

class AppTextStyles {
  static const TextStyle title = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.text,
  );

  static const TextStyle subtitle = TextStyle(fontSize: 16, color: Colors.grey);

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
}

class AppPadding {
  static const EdgeInsets screen = EdgeInsets.all(16);
  static const EdgeInsets card = EdgeInsets.all(12);
}

class AppRadius {
  static const BorderRadius card = BorderRadius.all(Radius.circular(12));

  static const BorderRadius button = BorderRadius.all(Radius.circular(10));
}
