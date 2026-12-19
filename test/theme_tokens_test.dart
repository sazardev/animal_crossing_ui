import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Design tokens', () {
    test('light theme matches the reference palette', () {
      final theme = ACUIThemeData.light();
      expect(theme.primaryColor, const Color(0xFF19C8B9));
      expect(theme.backgroundColor, const Color(0xFFF8F8F0));
      expect(theme.contentColor, const Color(0xFFF7F3DF));
      expect(theme.surfaceColor, const Color(0xFFF7F3DF));
      expect(theme.textColor, const Color(0xFF794F27));
      expect(theme.bodyTextColor, const Color(0xFF725D42));
      expect(theme.textMutedColor, const Color(0xFF8A7B66));
      expect(theme.textSecondaryColor, const Color(0xFF9F927D));
      expect(theme.borderColor, const Color(0xFFC4B89E));
      expect(theme.focusColor, const Color(0xFFFFCC00));
      expect(theme.shadowColor, const Color(0xFFBDAEA0));
      expect(theme.inputColor, const Color(0xFFFFFDF7));
      expect(theme.primaryHoverColor, const Color(0xFF3DD4C6));
      expect(theme.primaryActiveColor, const Color(0xFF11A89B));
    });

    test('island preset uses the reference theme', () {
      final preset = ACUIThemePresets.island();
      expect(preset.primaryColor, ACUIColors.primary);
      expect(preset.backgroundColor, ACUIColors.background);
      expect(ACUIThemePresets.characterThemes.first, 'island');
    });

    test('shadows are warm and 3D button shadow is 5px', () {
      expect(ACUIShadows.islandButton.single.offset, const Offset(0, 5));
      expect(ACUIShadows.islandButton.single.color, ACUIColors.shadowButton);
      expect(ACUIShadows.islandButton.single.blurRadius, 0);
      expect(ACUIShadows.md.single.offset, const Offset(0, 3));
    });

    test('typography bundles Nunito', () {
      expect(ACUITextStyles.bodyMedium.fontFamily, 'Nunito');
      expect(ACUITextStyles.bodyMedium.fontWeight, FontWeight.w500);
      expect(ACUITextStyles.titleMedium.fontWeight, FontWeight.w700);
    });
  });

  group('Theme derivation', () {
    test('non-island presets derive component tokens from their palette', () {
      final autumn = ACUIThemePresets.autumn();
      expect(autumn.contentColor, autumn.surfaceColor);
      expect(autumn.bodyTextColor, autumn.textColor);
      expect(autumn.textMutedColor, autumn.textSecondaryColor);
      expect(autumn.textDisabledColor, autumn.disabledColor);
      expect(autumn.inputColor, isNot(ACUIColors.backgroundInput));
      expect(
        autumn.primaryBackgroundColor,
        isNot(ACUIColors.primaryBackground),
      );
      expect(autumn.shadowColor, isNot(ACUIColors.shadowButton));
    });

    test('contrast helper picks readable foregrounds', () {
      expect(
        acuiForegroundOn(const Color(0xFFF7CD67)),
        const Color(0xFF2B2620),
      );
      expect(
        acuiForegroundOn(const Color(0xFF4B0082)),
        const Color(0xFFFFFFFF),
      );
      expect(
        acuiContrastRatio(
          acuiForegroundOn(const Color(0xFF19C8B9)),
          const Color(0xFF19C8B9),
        ),
        greaterThanOrEqualTo(4.5),
      );
    });
  });
}
