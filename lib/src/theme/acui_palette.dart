import 'package:flutter/widgets.dart';

import 'acui_colors.dart';

/// The 12-color "island palette" shared by Cards, Tags, Badges and Chips.
///
/// Each tone carries a solid fill + foreground pair and a matching soft
/// "pattern" combination (tinted background, dot colors, border and ink).
enum ACUIIslandColor {
  appPink,
  purple,
  appBlue,
  appYellow,
  appOrange,
  appTeal,
  appGreen,
  appRed,
  limeGreen,
  yellowGreen,
  brown,
  warmPeachPink,
}

/// Resolved color values for an [ACUIIslandColor].
extension ACUIIslandColorX on ACUIIslandColor {
  /// Solid background color (Card / Tag / Badge fills).
  Color get solid {
    switch (this) {
      case ACUIIslandColor.appPink:
        return const Color(0xFFF8A6B2);
      case ACUIIslandColor.purple:
        return const Color(0xFFB77DEE);
      case ACUIIslandColor.appBlue:
        return const Color(0xFF889DF0);
      case ACUIIslandColor.appYellow:
        return const Color(0xFFF7CD67);
      case ACUIIslandColor.appOrange:
        return const Color(0xFFE59266);
      case ACUIIslandColor.appTeal:
        return const Color(0xFF82D5BB);
      case ACUIIslandColor.appGreen:
        return const Color(0xFF8AC68A);
      case ACUIIslandColor.appRed:
        return const Color(0xFFFC736D);
      case ACUIIslandColor.limeGreen:
        return const Color(0xFFD1DA49);
      case ACUIIslandColor.yellowGreen:
        return const Color(0xFFECDF52);
      case ACUIIslandColor.brown:
        return const Color(0xFF9A835A);
      case ACUIIslandColor.warmPeachPink:
        return const Color(0xFFE18C6F);
    }
  }

  /// Foreground color that sits on [solid].
  Color get onSolid {
    switch (this) {
      case ACUIIslandColor.appYellow:
      case ACUIIslandColor.yellowGreen:
        return ACUIColors.textBody;
      case ACUIIslandColor.limeGreen:
        return const Color(0xFF3D5A1A);
      default:
        return const Color(0xFFFFFFFF);
    }
  }

  /// Tinted background used by the Card pattern variant and soft Tags.
  Color get patternBackground {
    switch (this) {
      case ACUIIslandColor.appPink:
        return const Color(0xFFFDE4E8);
      case ACUIIslandColor.purple:
        return const Color(0xFFF0E8FF);
      case ACUIIslandColor.appBlue:
        return const Color(0xFFE8EDFF);
      case ACUIIslandColor.appYellow:
        return const Color(0xFFFFF8E0);
      case ACUIIslandColor.appOrange:
        return const Color(0xFFFFF0E8);
      case ACUIIslandColor.appTeal:
        return const Color(0xFFE8FAF5);
      case ACUIIslandColor.appGreen:
        return const Color(0xFFE8F5E8);
      case ACUIIslandColor.appRed:
        return const Color(0xFFFFE8E8);
      case ACUIIslandColor.limeGreen:
        return const Color(0xFFF5F8E0);
      case ACUIIslandColor.yellowGreen:
        return const Color(0xFFFFFDE8);
      case ACUIIslandColor.brown:
        return const Color(0xFFF5F0E0);
      case ACUIIslandColor.warmPeachPink:
        return const Color(0xFFFFF0E8);
    }
  }

  /// Border color for the pattern Card and outlined/dashed Tags.
  Color get patternBorder => solid;

  /// Deeper ink used on [patternBackground].
  Color get patternText {
    switch (this) {
      case ACUIIslandColor.appPink:
        return const Color(0xFFA85565);
      case ACUIIslandColor.purple:
        return const Color(0xFF6A3A9A);
      case ACUIIslandColor.appBlue:
        return const Color(0xFF4A5A8A);
      case ACUIIslandColor.appYellow:
        return const Color(0xFF7A6528);
      case ACUIIslandColor.appOrange:
        return const Color(0xFF8A4A2A);
      case ACUIIslandColor.appTeal:
        return const Color(0xFF2A6B5A);
      case ACUIIslandColor.appGreen:
        return const Color(0xFF3A6B3A);
      case ACUIIslandColor.appRed:
        return const Color(0xFF9A3A3A);
      case ACUIIslandColor.limeGreen:
        return const Color(0xFF5A6B28);
      case ACUIIslandColor.yellowGreen:
        return const Color(0xFF6A5A28);
      case ACUIIslandColor.brown:
        return const Color(0xFF5A4A2A);
      case ACUIIslandColor.warmPeachPink:
        return const Color(0xFF8A4A2A);
    }
  }

  /// Primary dot layer of the pattern background (28px grid, 1.4px radius).
  Color get patternDotPrimary => solid.withValues(alpha: 0.18);

  /// Secondary dot layer of the pattern background (14px grid, 1px radius).
  Color get patternDotSecondary =>
      Color.lerp(solid, const Color(0xFFFFFFFF), 0.55)!.withValues(alpha: 0.14);

  /// Solid Tag background (aligned with Card / Badge palette).
  Color get tagSolid => solid;

  /// Solid Tag foreground (reference uses white across the palette).
  Color get tagOnSolid => const Color(0xFFFFFFFF);

  /// Tag soft-variant pastel background.
  Color get tagSoftBackground {
    switch (this) {
      case ACUIIslandColor.appPink:
        return const Color(0xFFFCE4EC);
      case ACUIIslandColor.purple:
        return const Color(0xFFF3E5F5);
      case ACUIIslandColor.appBlue:
        return const Color(0xFFE6F0FF);
      case ACUIIslandColor.appYellow:
        return const Color(0xFFFFF8E1);
      case ACUIIslandColor.appOrange:
        return const Color(0xFFFFF3E0);
      case ACUIIslandColor.appTeal:
        return const Color(0xFFE0F2F1);
      case ACUIIslandColor.appGreen:
        return const Color(0xFFE8F5E9);
      case ACUIIslandColor.appRed:
        return const Color(0xFFFFEBEE);
      case ACUIIslandColor.limeGreen:
        return const Color(0xFFF1F8E9);
      case ACUIIslandColor.yellowGreen:
        return const Color(0xFFF9FBE7);
      case ACUIIslandColor.brown:
        return const Color(0xFFEFEBE9);
      case ACUIIslandColor.warmPeachPink:
        return const Color(0xFFFBE9E7);
    }
  }

  /// Tag soft-variant deeper ink.
  Color get tagSoftText {
    switch (this) {
      case ACUIIslandColor.appPink:
        return const Color(0xFFC2185B);
      case ACUIIslandColor.purple:
        return const Color(0xFF7B1FA2);
      case ACUIIslandColor.appBlue:
        return const Color(0xFF1565C0);
      case ACUIIslandColor.appYellow:
        return const Color(0xFFF9A825);
      case ACUIIslandColor.appOrange:
        return const Color(0xFFE65100);
      case ACUIIslandColor.appTeal:
        return const Color(0xFF00695C);
      case ACUIIslandColor.appGreen:
        return const Color(0xFF2E7D32);
      case ACUIIslandColor.appRed:
        return const Color(0xFFC62828);
      case ACUIIslandColor.limeGreen:
        return const Color(0xFF558B2F);
      case ACUIIslandColor.yellowGreen:
        return const Color(0xFF827717);
      case ACUIIslandColor.brown:
        return const Color(0xFF4E342E);
      case ACUIIslandColor.warmPeachPink:
        return const Color(0xFFBF360C);
    }
  }
}
