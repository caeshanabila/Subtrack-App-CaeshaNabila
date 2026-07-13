import 'package:flutter/material.dart';
import '/resources/themes/color_styles.dart';
import 'package:nylo_framework/nylo_framework.dart';

/* Light Theme Colors
|-------------------------------------------------------------------------- */

class LightThemeColors extends ColorStyles {
  /// Colors for general use.
  @override
  GeneralColors get general => const GeneralColors(
    // Background utama aplikasi
    background: Color(0xFFF8FAFC),

    // Text utama
    content: Color(0xFF0F172A),

    // Primary SubTrack
    primaryAccent: Color(0xFF2563EB),

    // Card
    surface: Colors.white,

    // Text di dalam card
    surfaceContent: Color(0xFF0F172A),
  );

  /// Colors for the app bar.
  @override
  AppBarColors get appBar =>
      const AppBarColors(background: Colors.white, content: Color(0xFF0F172A));

  /// Colors for the bottom tab bar.
  @override
  BottomTabBarColors get bottomTabBar => const BottomTabBarColors(
    background: Colors.white,

    // Active navigation
    iconSelected: Color(0xFF2563EB),

    // Inactive navigation
    iconUnselected: Color(0xFF94A3B8),

    labelSelected: Color(0xFF2563EB),

    labelUnselected: Color(0xFF64748B),
  );
}
