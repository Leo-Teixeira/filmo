import 'package:filmo/core/design_system/colors/app_colors.dart';
import 'package:filmo/core/design_system/typo/app_typo.dart';
import 'package:flutter/material.dart';

abstract final class DarkTheme {
  static ThemeData get theme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.surfaceContainer,
      textTheme: TextTheme(
        displaySmall: AppTypo.displaySmall,
        headlineSmall: AppTypo.headlineSmall,
        titleMedium: AppTypo.titleMedium,
        bodyMedium: AppTypo.bodyMedium,
        labelLarge: AppTypo.labelLarge,
        labelSmall: AppTypo.labelSmall,
      ),
    );
  }
}
