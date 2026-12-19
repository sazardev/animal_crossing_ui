part of '../acui_linear_progress.dart';

/// Resolves gradient stops for each progress tone and completion state.
class _ProgressPalette {
  const _ProgressPalette._();

  static List<Color> fillColors({
    required ACUIProgressTone tone,
    required Color? color,
    required bool done,
  }) {
    if (color != null || tone == ACUIProgressTone.teal) {
      final base = color ?? ACUIColors.primary;
      if (done) {
        return [acuiLighten(base, 0.35), acuiLighten(base, 0.18)];
      }
      return [acuiLighten(base, 0.22), base, acuiDarken(base, 0.08)];
    }
    switch (tone) {
      case ACUIProgressTone.yellow:
        return done
            ? const [Color(0xFFFFE6A3), Color(0xFFFFD158)]
            : const [Color(0xFFFDCA49), Color(0xFFF6BD35)];
      case ACUIProgressTone.green:
        return done
            ? const [Color(0xFFB5E99F), Color(0xFF7BD45C)]
            : const [Color(0xFF87BF43), Color(0xFF7BB03B)];
      case ACUIProgressTone.brown:
        return done
            ? const [Color(0xFFC7B79D), Color(0xFFAB9671)]
            : const [Color(0xFF9A835A), Color(0xFF8B744D)];
      case ACUIProgressTone.pink:
        return done
            ? const [Color(0xFFFFD0D8), Color(0xFFF58B9E)]
            : const [Color(0xFFF8A6B2), Color(0xFFF394A2)];
      case ACUIProgressTone.teal:
        return done
            ? const [Color(0xFF7FE0D5), Color(0xFF3DD4C6)]
            : const [Color(0xFF3DD4C6), Color(0xFF19C8B9), Color(0xFF14B6A8)];
    }
  }
}
