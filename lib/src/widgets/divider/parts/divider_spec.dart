part of '../acui_divider.dart';

/// Resolved height, color and painter for a divider style.
class _DividerSpec {
  const _DividerSpec({
    required this.height,
    required this.color,
    required this.painter,
  });

  final double height;
  final Color color;
  final CustomPainter painter;

  factory _DividerSpec.resolve({
    required ACUIDividerStyle style,
    required Color? colorOverride,
    required double? thicknessOverride,
    required Color themePrimary,
  }) {
    switch (style) {
      case ACUIDividerStyle.dashedBrown:
        final color = colorOverride ?? ACUIColors.border;
        return _DividerSpec(
          height: 12,
          color: color,
          painter: _DashedLinePainter(
            color: color,
            thickness: thicknessOverride ?? 2,
            dash: 6,
            gap: 6,
          ),
        );
      case ACUIDividerStyle.thin:
        final color = colorOverride ?? ACUIReferenceColors.dividerThin;
        return _DividerSpec(
          height: 1,
          color: color,
          painter: _DashedLinePainter(
            color: color,
            thickness: thicknessOverride ?? 1,
            dash: double.infinity,
            gap: 0,
          ),
        );
      case ACUIDividerStyle.hairline:
        final color = colorOverride ?? ACUIReferenceColors.dividerHairline;
        return _DividerSpec(
          height: 1,
          color: color,
          painter: _DashedLinePainter(
            color: color,
            thickness: thicknessOverride ?? 1,
            dash: 3,
            gap: 3,
          ),
        );
      case ACUIDividerStyle.waveYellow:
        final color = colorOverride ?? ACUIReferenceColors.dividerWave;
        return _DividerSpec(
          height: 14,
          color: color,
          painter: _WaveLinePainter(
            color: color,
            thickness: thicknessOverride ?? 2.5,
            period: 40,
            amplitude: 7,
            wave: _WaveShape.sine,
          ),
        );
      case ACUIDividerStyle.squiggle:
        final color = colorOverride ?? themePrimary;
        return _DividerSpec(
          height: 10,
          color: color,
          painter: _WaveLinePainter(
            color: color,
            thickness: thicknessOverride ?? 5,
            period: 120,
            amplitude: 2.5,
            wave: _WaveShape.squiggle,
          ),
        );
    }
  }
}
