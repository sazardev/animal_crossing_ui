import 'package:flutter/widgets.dart';
import 'acui_colors.dart';

/// Theme data for Animal Crossing UI applications.
/// Provides consistent styling across the app with light and dark mode support.
class ACUIThemeData {
  const ACUIThemeData({
    required this.brightness,
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.surfaceColor,
    required this.textColor,
    required this.textSecondaryColor,
    required this.borderColor,
    required this.disabledColor,
    required this.errorColor,
    required this.successColor,
    required this.warningColor,
    required this.infoColor,
  });

  final Brightness brightness;
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final Color surfaceColor;
  final Color textColor;
  final Color textSecondaryColor;
  final Color borderColor;
  final Color disabledColor;
  final Color errorColor;
  final Color successColor;
  final Color warningColor;
  final Color infoColor;

  bool get isDark => brightness == Brightness.dark;
  bool get isLight => brightness == Brightness.light;

  /// Light theme with soft, pastel colors
  factory ACUIThemeData.light() {
    return const ACUIThemeData(
      brightness: Brightness.light,
      primaryColor: ACUIColors.leafGreen,
      secondaryColor: ACUIColors.skyBlue,
      backgroundColor: ACUIColors.backgroundLight,
      surfaceColor: ACUIColors.surfaceLight,
      textColor: ACUIColors.textLight,
      textSecondaryColor: ACUIColors.textSecondaryLight,
      borderColor: ACUIColors.borderLight,
      disabledColor: ACUIColors.disabledLight,
      errorColor: ACUIColors.error,
      successColor: ACUIColors.success,
      warningColor: ACUIColors.warning,
      infoColor: ACUIColors.info,
    );
  }

  /// Dark theme with cozy, warm colors
  factory ACUIThemeData.dark() {
    return const ACUIThemeData(
      brightness: Brightness.dark,
      primaryColor: ACUIColors.leafGreen,
      secondaryColor: ACUIColors.lavender,
      backgroundColor: ACUIColors.backgroundDark,
      surfaceColor: ACUIColors.surfaceDark,
      textColor: ACUIColors.textDark,
      textSecondaryColor: ACUIColors.textSecondaryDark,
      borderColor: ACUIColors.borderDark,
      disabledColor: ACUIColors.disabledDark,
      errorColor: ACUIColors.error,
      successColor: ACUIColors.success,
      warningColor: ACUIColors.warning,
      infoColor: ACUIColors.info,
    );
  }

  /// Create a copy with some properties overridden
  ACUIThemeData copyWith({
    Brightness? brightness,
    Color? primaryColor,
    Color? secondaryColor,
    Color? backgroundColor,
    Color? surfaceColor,
    Color? textColor,
    Color? textSecondaryColor,
    Color? borderColor,
    Color? disabledColor,
    Color? errorColor,
    Color? successColor,
    Color? warningColor,
    Color? infoColor,
  }) {
    return ACUIThemeData(
      brightness: brightness ?? this.brightness,
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      surfaceColor: surfaceColor ?? this.surfaceColor,
      textColor: textColor ?? this.textColor,
      textSecondaryColor: textSecondaryColor ?? this.textSecondaryColor,
      borderColor: borderColor ?? this.borderColor,
      disabledColor: disabledColor ?? this.disabledColor,
      errorColor: errorColor ?? this.errorColor,
      successColor: successColor ?? this.successColor,
      warningColor: warningColor ?? this.warningColor,
      infoColor: infoColor ?? this.infoColor,
    );
  }

  /// Get text style with theme color applied
  TextStyle getTextStyle(TextStyle style) {
    return style.copyWith(color: textColor);
  }
}
