import 'package:flutter/widgets.dart';

import 'acui_colors.dart';

part 'parts/theme_copy.dart';
part 'parts/theme_variants.dart';

/// Theme data for Animal Crossing UI applications.
///
/// Provides a consistent set of colors and derived "island" design tokens
/// (cream surfaces, mint primary, warm brown text, 3D shadow colors, focus
/// yellow) with light and dark mode support.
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
    Color? contentColor,
    Color? bodyTextColor,
    Color? textMutedColor,
    Color? textDisabledColor,
    Color? borderLightColor,
    Color? secondaryBackgroundColor,
    Color? inputColor,
    Color? inputDisabledColor,
    Color? focusColor,
    Color? shadowColor,
    Color? primaryHoverColor,
    Color? primaryActiveColor,
    Color? primaryBackgroundColor,
    Color? onPrimaryColor,
    Color? successHoverColor,
    Color? successActiveColor,
    Color? warningActiveColor,
    Color? errorHoverColor,
    Color? errorActiveColor,
  }) : _contentColor = contentColor,
       _bodyTextColor = bodyTextColor,
       _textMutedColor = textMutedColor,
       _textDisabledColor = textDisabledColor,
       _borderLightColor = borderLightColor,
       _secondaryBackgroundColor = secondaryBackgroundColor,
       _inputColor = inputColor,
       _inputDisabledColor = inputDisabledColor,
       _focusColor = focusColor,
       _shadowColor = shadowColor,
       _primaryHoverColor = primaryHoverColor,
       _primaryActiveColor = primaryActiveColor,
       _primaryBackgroundColor = primaryBackgroundColor,
       _onPrimaryColor = onPrimaryColor,
       _successHoverColor = successHoverColor,
       _successActiveColor = successActiveColor,
       _warningActiveColor = warningActiveColor,
       _errorHoverColor = errorHoverColor,
       _errorActiveColor = errorActiveColor;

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

  final Color? _contentColor;
  final Color? _bodyTextColor;
  final Color? _textMutedColor;
  final Color? _textDisabledColor;
  final Color? _borderLightColor;
  final Color? _secondaryBackgroundColor;
  final Color? _inputColor;
  final Color? _inputDisabledColor;
  final Color? _focusColor;
  final Color? _shadowColor;
  final Color? _primaryHoverColor;
  final Color? _primaryActiveColor;
  final Color? _primaryBackgroundColor;
  final Color? _onPrimaryColor;
  final Color? _successHoverColor;
  final Color? _successActiveColor;
  final Color? _warningActiveColor;
  final Color? _errorHoverColor;
  final Color? _errorActiveColor;

  bool get isDark => brightness == Brightness.dark;
  bool get isLight => brightness == Brightness.light;

  // ---------------------------------------------------------------------------
  // Resolved island tokens
  // ---------------------------------------------------------------------------

  /// Content-area / card cream surface. Falls back to the theme's required
  /// [surfaceColor] so custom presets keep their own card color.
  Color get contentColor => _contentColor ?? surfaceColor;

  /// Body text color inside components. Falls back to the theme [textColor]
  /// for presets that do not override the finer island token.
  Color get bodyTextColor => _bodyTextColor ?? textColor;

  /// Supporting muted text.
  Color get textMutedColor => _textMutedColor ?? textSecondaryColor;

  /// Disabled text.
  Color get textDisabledColor => _textDisabledColor ?? disabledColor;

  /// Hairline border / divider color.
  Color get borderLightColor =>
      _borderLightColor ??
      (isDark
          ? Color.lerp(borderColor, backgroundColor, 0.35)!
          : Color.lerp(borderColor, backgroundColor, 0.55)!);

  /// Secondary surface.
  Color get secondaryBackgroundColor =>
      _secondaryBackgroundColor ?? surfaceColor;

  /// Input background.
  Color get inputColor =>
      _inputColor ??
      (isDark
          ? Color.lerp(backgroundColor, const Color(0xFFFFFFFF), 0.06)!
          : Color.lerp(backgroundColor, const Color(0xFFFFFFFF), 0.55)!);

  /// Disabled input background.
  Color get inputDisabledColor =>
      _inputDisabledColor ??
      (isDark
          ? Color.lerp(backgroundColor, const Color(0xFFFFFFFF), 0.12)!
          : disabledColor);

  /// Focus ring yellow (`#FFCC00`).
  Color get focusColor => _focusColor ?? ACUIColors.focusYellow;

  /// Pixel-stacked 3D button shadow color.
  Color get shadowColor =>
      _shadowColor ??
      (isDark
          ? Color.lerp(backgroundColor, const Color(0xFF000000), 0.35)!
          : Color.lerp(borderColor, const Color(0xFF3D3428), 0.18)!);

  Color get primaryHoverColor =>
      _primaryHoverColor ??
      (isDark
          ? Color.lerp(primaryColor, const Color(0xFFFFFFFF), 0.16)!
          : Color.lerp(primaryColor, const Color(0xFFFFFFFF), 0.18)!);

  Color get primaryActiveColor =>
      _primaryActiveColor ??
      (isDark
          ? Color.lerp(primaryColor, const Color(0xFF000000), 0.16)!
          : Color.lerp(primaryColor, const Color(0xFF000000), 0.14)!);

  Color get primaryBackgroundColor =>
      _primaryBackgroundColor ??
      (isDark
          ? Color.lerp(backgroundColor, primaryColor, 0.22)!
          : Color.lerp(backgroundColor, primaryColor, 0.12)!);

  Color get onPrimaryColor =>
      _onPrimaryColor ??
      (primaryColor.computeLuminance() > 0.45
          ? const Color(0xFF2B2620)
          : const Color(0xFFFFFFFF));

  Color get successHoverColor =>
      _successHoverColor ??
      Color.lerp(successColor, const Color(0xFFFFFFFF), 0.16)!;

  Color get successActiveColor =>
      _successActiveColor ??
      Color.lerp(successColor, const Color(0xFF000000), 0.16)!;

  Color get warningActiveColor =>
      _warningActiveColor ??
      Color.lerp(warningColor, const Color(0xFF000000), 0.14)!;

  Color get errorHoverColor =>
      _errorHoverColor ??
      Color.lerp(errorColor, const Color(0xFFFFFFFF), 0.14)!;

  Color get errorActiveColor =>
      _errorActiveColor ??
      Color.lerp(errorColor, const Color(0xFF000000), 0.14)!;

  /// Light theme with the official Animal Island cream + mint + brown palette.
  factory ACUIThemeData.light() => _lightTheme();

  /// Dark theme with cozy, warm parchment-in-the-dark tones.
  factory ACUIThemeData.dark() => _darkTheme();

  /// Create a copy with some properties overridden.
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
    Color? contentColor,
    Color? bodyTextColor,
    Color? textMutedColor,
    Color? textDisabledColor,
    Color? borderLightColor,
    Color? secondaryBackgroundColor,
    Color? inputColor,
    Color? inputDisabledColor,
    Color? focusColor,
    Color? shadowColor,
    Color? primaryHoverColor,
    Color? primaryActiveColor,
    Color? primaryBackgroundColor,
    Color? onPrimaryColor,
    Color? successHoverColor,
    Color? successActiveColor,
    Color? warningActiveColor,
    Color? errorHoverColor,
    Color? errorActiveColor,
  }) {
    return _copyTheme(
      this,
      brightness: brightness,
      primaryColor: primaryColor,
      secondaryColor: secondaryColor,
      backgroundColor: backgroundColor,
      surfaceColor: surfaceColor,
      textColor: textColor,
      textSecondaryColor: textSecondaryColor,
      borderColor: borderColor,
      disabledColor: disabledColor,
      errorColor: errorColor,
      successColor: successColor,
      warningColor: warningColor,
      infoColor: infoColor,
      contentColor: contentColor,
      bodyTextColor: bodyTextColor,
      textMutedColor: textMutedColor,
      textDisabledColor: textDisabledColor,
      borderLightColor: borderLightColor,
      secondaryBackgroundColor: secondaryBackgroundColor,
      inputColor: inputColor,
      inputDisabledColor: inputDisabledColor,
      focusColor: focusColor,
      shadowColor: shadowColor,
      primaryHoverColor: primaryHoverColor,
      primaryActiveColor: primaryActiveColor,
      primaryBackgroundColor: primaryBackgroundColor,
      onPrimaryColor: onPrimaryColor,
      successHoverColor: successHoverColor,
      successActiveColor: successActiveColor,
      warningActiveColor: warningActiveColor,
      errorHoverColor: errorHoverColor,
      errorActiveColor: errorActiveColor,
    );
  }

  /// Get text style with theme color applied
  TextStyle getTextStyle(TextStyle style) {
    return style.copyWith(color: textColor);
  }
}
