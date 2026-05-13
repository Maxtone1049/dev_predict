import 'package:betspae/assets/app_colors.dart';
import 'package:flutter/material.dart';

class ThemeHelper {
  static const _lightThemeColors = {
    'background': AppColors.grey50,
    'surface': AppColors.white,
    'appBar': AppColors.white,
    'appBarText': AppColors.primary,
    'primaryText': AppColors.primary,
    'secondaryText': AppColors.textlight,
    'tertiaryText': AppColors.secondarytext,
    'divider': AppColors.dividerColor,
    'icon': AppColors.primary,
    'card': AppColors.white,
    'bottomNav': AppColors.white,
    'loader': AppColors.black,
    'overlay': Color(0x33000000),
  };

  static const _darkThemeColors = {
    'background': AppColors.darkBlue,
    'surface': AppColors.cardDark,
    'appBar': AppColors.navy,
    'appBarText': AppColors.textPrimary,
    'primaryText': AppColors.textPrimary,
    'secondaryText': AppColors.textSecondary,
    'tertiaryText': AppColors.textSecondary,
    'divider': AppColors.divider,
    'icon': AppColors.accent,
    'card': AppColors.cardDark,
    'bottomNav': AppColors.navy,
    'loader': AppColors.accent,
    'overlay': Color(0x33FFFFFF),
  };

  /// Get theme-appropriate color based on current theme mode
  static Color getColor(
    BuildContext context,
    String colorKey,
    ThemeMode? themeMode,
  ) {
    final brightness = MediaQuery.of(context).platformBrightness;
    final isDark = themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system && brightness == Brightness.dark);

    final colors = isDark ? _darkThemeColors : _lightThemeColors;
    return colors[colorKey] ?? Colors.transparent;
  }

  /// Get all light theme colors
  static Map<String, Color> getLightColors() => Map.from(_lightThemeColors);

  /// Get all dark theme colors
  static Map<String, Color> getDarkColors() => Map.from(_darkThemeColors);

  /// Check if current theme is dark
  static bool isDarkTheme(BuildContext context, ThemeMode? themeMode) {
    final brightness = MediaQuery.of(context).platformBrightness;
    return themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system && brightness == Brightness.dark);
  }

  /// Get text color based on theme
  static Color getTextColor(BuildContext context, ThemeMode? themeMode,
      {bool primary = true}) {
    if (primary) {
      return getColor(context, 'primaryText', themeMode);
    }
    return getColor(context, 'secondaryText', themeMode);
  }

  /// Get background color based on theme
  static Color getBackgroundColor(BuildContext context, ThemeMode? themeMode) {
    return getColor(context, 'background', themeMode);
  }

  /// Get surface color based on theme
  static Color getSurfaceColor(BuildContext context, ThemeMode? themeMode) {
    return getColor(context, 'surface', themeMode);
  }
}

/// Extension for easier access to theme colors
extension ThemeColorExt on BuildContext {
  Color getColor(String colorKey, ThemeMode? themeMode) =>
      ThemeHelper.getColor(this, colorKey, themeMode);

  Color getTextColor(ThemeMode? themeMode, {bool primary = true}) =>
      ThemeHelper.getTextColor(this, themeMode, primary: primary);

  Color getBackgroundColor(ThemeMode? themeMode) =>
      ThemeHelper.getBackgroundColor(this, themeMode);

  Color getSurfaceColor(ThemeMode? themeMode) =>
      ThemeHelper.getSurfaceColor(this, themeMode);

  bool isDarkTheme(ThemeMode? themeMode) =>
      ThemeHelper.isDarkTheme(this, themeMode);
}
