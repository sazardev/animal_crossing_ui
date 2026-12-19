import 'dart:ui';

/// Animal Crossing UI color palette inspired by the warm, pastoral
/// "Animal Island" design language: cream parchment backgrounds,
/// mint-teal primary, earthy brown typography and soft pastel accents.
class ACUIColors {
  ACUIColors._();

  // ---------------------------------------------------------------------------
  // Brand / primary (mint teal)
  // ---------------------------------------------------------------------------
  static const Color primary = Color(0xFF19C8B9);
  static const Color primaryHover = Color(0xFF3DD4C6);
  static const Color primaryActive = Color(0xFF11A89B);
  static const Color primaryBackground = Color(0xFFE6F9F6);

  // ---------------------------------------------------------------------------
  // Status colors
  // ---------------------------------------------------------------------------
  static const Color success = Color(0xFF6FBA2C);
  static const Color successHover = Color(0xFF85CC45);
  static const Color successActive = Color(0xFF5A9E1E);

  static const Color warning = Color(0xFFF5C31C);
  static const Color warningHover = Color(0xFFF7D04A);
  static const Color warningActive = Color(0xFFDBA90E);

  static const Color error = Color(0xFFE05A5A);
  static const Color errorHover = Color(0xFFE87878);
  static const Color errorActive = Color(0xFFC94444);

  static const Color info = Color(0xFF19C8B9);

  // ---------------------------------------------------------------------------
  // Typography (warm brown family)
  // ---------------------------------------------------------------------------
  /// Header / sidebar primary text.
  static const Color textPrimary = Color(0xFF794F27);

  /// Body text inside components.
  static const Color textBody = Color(0xFF725D42);

  /// Supporting / light brown text.
  static const Color textMuted = Color(0xFF8A7B66);

  /// Secondary / de-emphasised text.
  static const Color textSecondary = Color(0xFF9F927D);

  /// Disabled text.
  static const Color textDisabled = Color(0xFFC4B89E);

  // ---------------------------------------------------------------------------
  // Borders
  // ---------------------------------------------------------------------------
  static const Color border = Color(0xFFC4B89E);
  static const Color borderHover = Color(0xFFA89878);
  static const Color borderLight = Color(0xFFE8E2D6);
  static const Color borderSoft = Color(0xFFDCD8D1);
  static const Color borderStrong = Color(0xFF827157);
  static const Color cardDashedBorder = Color(0xFFE8DCC8);
  static const Color cardPatternBorder = Color(0xFFD4C4A8);

  // ---------------------------------------------------------------------------
  // Backgrounds (cream parchment)
  // ---------------------------------------------------------------------------
  static const Color background = Color(0xFFF8F8F0);
  static const Color backgroundContent = Color(0xFFF7F3DF);
  static const Color backgroundSecondary = Color(0xFFF0E8D8);
  static const Color backgroundDisabled = Color(0xFFF0ECE2);
  static const Color backgroundInput = Color(0xFFFFFDF7);
  static const Color backgroundInputDisabled = Color(0xFFECE8DC);
  static const Color backgroundDashed = Color(0xFFFAF8F2);
  static const Color backgroundSoftTag = Color(0xFFF5F0E6);
  static const Color backgroundDropdown = Color(0xFFFFEEA0);
  static const Color backgroundRowHover = Color(0xFFECE4CC);

  // ---------------------------------------------------------------------------
  // Focus / selection
  // ---------------------------------------------------------------------------
  static const Color focusYellow = Color(0xFFFFCC00);
  static const Color focusYellowHover = Color(0xFFFFD54F);
  static const Color focusYellowDark = Color(0xFFE0B800);
  static const Color focusAmber = Color(0xFFFFC107);
  static const Color sidebarActive = Color(0xFFB7C6E5);
  static const Color sidebarHover = Color(0xFFD6DFF0);

  // ---------------------------------------------------------------------------
  // 3D / inset shadows
  // ---------------------------------------------------------------------------
  static const Color shadowButton = Color(0xFFBDAEA0);
  static const Color shadowInput = Color(0xFFD4C9B4);
  static const Color shadowInputHover = Color(0xFFC4B89E);
  static const Color shadowSwitchOn = Color(0xFF5A9E1E);
  static const Color shadowWarm = Color(0xFF3D3428);

  // ---------------------------------------------------------------------------
  // Overlay
  // ---------------------------------------------------------------------------
  static const Color mask = Color(0x59000000);
  static const Color maskSoft = Color(0x2E000000);

  // ---------------------------------------------------------------------------
  // Legacy / convenience aliases (kept for backwards compatibility)
  // ---------------------------------------------------------------------------
  static const Color leafGreen = success;
  static const Color skyBlue = Color(0xFF889DF0);
  static const Color sunsetOrange = Color(0xFFE59266);
  static const Color cherryBlossom = Color(0xFFF8A6B2);
  static const Color lavender = Color(0xFFB77DEE);

  static const Color creamWhite = background;
  static const Color softBeige = backgroundSecondary;
  static const Color warmTan = Color(0xFFE8DCC8);
  static const Color lightBrown = border;

  static const Color backgroundLight = background;
  static const Color backgroundDark = Color(0xFF211C15);

  static const Color surfaceLight = backgroundContent;
  static const Color surfaceDark = Color(0xFF322B20);

  static const Color textLight = textPrimary;
  static const Color textDark = Color(0xFFF5EDDC);
  static const Color textSecondaryLight = textSecondary;
  static const Color textSecondaryDark = Color(0xFFC9BBA3);

  static const Color accentYellow = Color(0xFFF7CD67);
  static const Color accentPeach = Color(0xFFE18C6F);
  static const Color accentMint = Color(0xFF82D5BB);
  static const Color accentCoral = Color(0xFFFC736D);

  static const Color borderLightLegacy = borderLight;
  static const Color borderDark = Color(0xFF5A4F3D);

  static const Color disabledLight = backgroundDisabled;
  static const Color disabledDark = Color(0xFF4A4132);
}
