import 'package:flutter/material.dart';
import 'package:fetch_daily/core/theme/colors.dart';
import 'package:fetch_daily/core/theme/typography.dart';

abstract class FetchTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: FetchColors.cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: FetchColors.pinkDeep,
          primary: FetchColors.pinkDeep,
          surface: FetchColors.surface,
          // ignore: deprecated_member_use
          background: FetchColors.cream,
        ),
        textTheme: FetchTypography.textTheme,
      );
}
