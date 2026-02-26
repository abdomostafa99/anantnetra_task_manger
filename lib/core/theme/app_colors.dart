import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // ✅ private constructor عشان محدش يعمل instance من الكلاس

  //  main
  static const Color primary =
      Color.fromARGB(255, 2, 119, 214); // الأحمر الأساسي
  static const Color secondary = Color(0xFFFFC107); // لون ثانوي (ذهبي/أصفر)
  static const Color background = Color(0xFFF9F9F9);
  static const Color surface = Colors.white;

  //  text
  static const Color textPrimary = Colors.black;
  static const Color textSecondary = Colors.black54;
  static const Color textLight = Colors.white;

  //  status
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFA000);
  static const Color info = Color(0xFF2196F3);

  //   more
  static final Color primaryLight = const Color(
    0xFFB10303,
  ).withValues(alpha: 0.1);
  static final Color primaryDark = const Color(0xFF7A0000);
}
