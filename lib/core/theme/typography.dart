import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fetch_daily/core/theme/colors.dart';

abstract class FetchTypography {
  static TextTheme get textTheme => TextTheme(
        displayLarge: GoogleFonts.fraunces(
          fontSize: 32,
          height: 40 / 32,
          fontWeight: FontWeight.w600,
          color: FetchColors.ink,
        ),
        displayMedium: GoogleFonts.fraunces(
          fontSize: 24,
          height: 32 / 24,
          fontWeight: FontWeight.w500,
          color: FetchColors.ink,
        ),
        headlineLarge: GoogleFonts.inter(
          fontSize: 20,
          height: 28 / 20,
          fontWeight: FontWeight.w600,
          color: FetchColors.ink,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 16,
          height: 24 / 16,
          fontWeight: FontWeight.w600,
          color: FetchColors.ink,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          height: 24 / 16,
          fontWeight: FontWeight.w400,
          color: FetchColors.ink,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          height: 20 / 14,
          fontWeight: FontWeight.w400,
          color: FetchColors.ink,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 14,
          height: 20 / 14,
          fontWeight: FontWeight.w500,
          color: FetchColors.ink,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 12,
          height: 16 / 12,
          fontWeight: FontWeight.w500,
          color: FetchColors.ink,
        ),
      );
}
