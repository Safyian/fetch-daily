import 'package:flutter/material.dart';
import 'package:fetch_daily/core/utils/time_block.dart';

class FetchColors {
  // Primary brand
  static const pink = Color(0xFFFFB6C9);
  static const pinkDeep = Color(0xFFE85A8C);
  static const pinkSubtle = Color(0xFFFFE5EC);

  // Backgrounds
  static const cream = Color(0xFFFFF8F2);
  static const surface = Color(0xFFFFFFFF);

  // Accents
  static const mint = Color(0xFFB8E6D1);
  static const peach = Color(0xFFFFD4B8);
  static const dusk = Color(0xFFC9A3C5);

  // Text
  static const ink = Color(0xFF1A1A1F);
  static const inkSoft = Color(0xFF6B6B73);
  static const inkFaint = Color(0xFFB3B3B8);
}

final blockGradient = {
  TimeBlock.morning: [FetchColors.peach.withValues(alpha: 0.4), FetchColors.cream],
  TimeBlock.afternoon: [FetchColors.cream, FetchColors.pinkSubtle],
  TimeBlock.evening: [FetchColors.dusk.withValues(alpha: 0.3), FetchColors.pinkSubtle],
};
