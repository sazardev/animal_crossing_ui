import 'dart:ui';

/// Reference component chrome colors from the Animal Island design system.
///
/// Semantic color tokens shared by widgets so components never hard-code
/// palette values inline.
abstract final class ACUIReferenceColors {
  // Primary / accents
  static const Color transparent = Color(0x00000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color tabActive = Color(0xFF0CC0B5);
  static const Color tabActiveText = Color(0xFFFFF9E3);

  // Inputs & search
  static const Color inputText = Color(0xFF794F3F);
  static const Color inputAffix = Color(0xFFA0936E);
  static const Color inputClearHover = Color(0x1A725D42);

  // Select / dropdown
  static const Color selectTriggerBackground = Color(0xFFFFFFFF);
  static const Color selectBorder = Color(0xFFE8DCC8);
  static const Color selectBorderHover = Color(0xFFD4C4A8);
  static const Color selectPlaceholder = Color(0xFFA09080);
  static const Color selectMenuBackground = Color(0xFFFFEEA0);
  static const Color selectMenuBackgroundDark = Color(0xFF3A3429);
  static const Color selectCursor = Color(0xFFF5A623);

  // Switch
  static const Color switchOn = Color(0xFF86D67A);
  static const Color switchOnHover = Color(0xFF7CCC70);
  static const Color switchOff = Color(0xFFD4C9B4);
  static const Color switchTrackShadow = Color(0xFF725D42);

  // Dialog / modal / drawer
  static const Color dialogBorder = Color(0xFF794F27);
  static const Color drawerShadow = Color(0xFF3D3428);
  static const Color overlayTint = Color(0x1F000000);

  // Cards, tags & badges
  static const Color tagNeutralInk = Color(0xFF8F734F);
  static const Color tagNeutralBorder = Color(0xFFD4C4A8);
  static const Color tagHoverShadow = Color(0x143D3428);
  static const Color badgeDefault = Color(0xFFFC736D);
  static const Color cardDashedBackground = Color(0xFFFAF8F2);
  static const Color cardDashedBorder = Color(0xFFE8DCC8);
  static const Color cardPatternBorder = Color(0xFFD4C4A8);

  // Dividers
  static const Color dividerThin = Color(0xFFE8DEC7);
  static const Color dividerHairline = Color(0xFFD5C3A2);
  static const Color dividerWave = Color(0xFFF5D04A);

  // Progress
  static const Color progressTrackBorder = Color(0xFFE2D6BD);
  static const Color progressTrackDot = Color(0x1AC4B89E);
  static const Color progressHighlight = Color(0x73FFFFFF);

  // Buttons
  static const Color buttonLoading = Color(0xFF0EC4B6);
  static const Color buttonLoadingBorder = Color(0xFF4DE2DA);

  // Table
  static const Color tableDivider = Color(0xFFF0E8D8);
  static const Color tableRowHover = Color(0xFFECE4CC);

  // Navigation / sidebar
  static const Color sidebarInk = Color(0xFF33415C);
  static const Color sidebarInkMuted = Color(0xFF4B5B7D);

  // Rating
  static const Color starInactive = Color(0xFFC4B89E);

  // Title ribbon (default green)
  static const Color titleGreen = Color(0xFF27D039);
  static const Color titleGreenBack = Color(0xFF20992A);
  static const Color titleGreenFold = Color(0xFF115017);

  // Tooltip
  static const Color tooltipBackground = Color(0xFFF7F3DF);
  static const Color tooltipShadow = Color(0x24794F27);

  // Scrims
  static const Color mask = Color(0x59000000);
  static const Color drawerMask = Color(0x2E000000);
  static const Color dialogMask = Color(0x80000000);

  // Game widgets
  static const Color weatherCloudy = Color(0xFFD7DEE6);
  static const Color weatherRainy = Color(0xFF889DF0);
  static const Color weatherSnowy = Color(0xFFC7E7EE);
  static const Color weatherClear = Color(0xFF5B5E9A);
  static const Color achievementBronze = Color(0xFFCD7F32);
  static const Color achievementSilver = Color(0xFFB8C4CC);
  static const Color notificationBadge = Color(0xFFFC736D);
  static const Color bellInk = Color(0xFF7A5C00);
  static const Color skeletonBase = Color(0xFFEFE8D4);
  static const Color skeletonHighlight = Color(0xFFF9F5E7);
}

/// Semantic tones shared by banners, toasts and notifications.
enum ACUINoticeTone { info, success, warning, error }

/// Resolved palette for a notification card of a given [ACUINoticeTone].
class ACUINoticeColors {
  const ACUINoticeColors({
    required this.background,
    required this.border,
    required this.iconBackground,
    required this.iconColor,
    required this.shadowColor,
  });

  final Color background;
  final Color border;
  final Color iconBackground;
  final Color iconColor;
  final Color shadowColor;
}

/// Official reference notification colors.
ACUINoticeColors acuiNoticeColors(ACUINoticeTone tone) {
  switch (tone) {
    case ACUINoticeTone.success:
      return const ACUINoticeColors(
        background: Color(0xFFF5FAE9),
        border: Color(0xFF6FBA2C),
        iconBackground: Color(0xFFD8EFC1),
        iconColor: Color(0xFF5A9E1E),
        shadowColor: Color(0x2E6FBA2C),
      );
    case ACUINoticeTone.warning:
      return const ACUINoticeColors(
        background: Color(0xFFFDF6D9),
        border: Color(0xFFF5C31C),
        iconBackground: Color(0xFFFBEAA1),
        iconColor: Color(0xFFB88A06),
        shadowColor: Color(0x33F5C31C),
      );
    case ACUINoticeTone.error:
      return const ACUINoticeColors(
        background: Color(0xFFFDE8E8),
        border: Color(0xFFE05A5A),
        iconBackground: Color(0xFFF7C8C8),
        iconColor: Color(0xFFC94444),
        shadowColor: Color(0x2EE05A5A),
      );
    case ACUINoticeTone.info:
      return const ACUINoticeColors(
        background: Color(0xFFECF9F6),
        border: Color(0xFF19C8B9),
        iconBackground: Color(0xFFC2ECE6),
        iconColor: Color(0xFF11A89B),
        shadowColor: Color(0x2E19C8B9),
      );
  }
}
