import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';

part 'parts/divider_painters.dart';
part 'parts/divider_spec.dart';

/// Visual styles for [ACUIDivider] taken from the reference CSS dividers.
enum ACUIDividerStyle {
  /// 2px dashed brown line on a 12px cadence (`#C4B89E`).
  dashedBrown,

  /// 1px solid hairline (`#E8DEC7`).
  thin,

  /// 1px fine dashed line on a 6px cadence (`#D5C3A2`).
  hairline,

  /// 2.5px yellow wave on a 40px period (`#F5D04A`).
  waveYellow,

  /// Thick teal squiggle on a 120px period (`#19C8B9`).
  squiggle,
}

/// A decorative Animal Island divider.
class ACUIDivider extends StatelessWidget {
  const ACUIDivider({
    this.color,
    this.thickness,
    this.indent = 0.0,
    this.endIndent = 0.0,
    this.height,
    this.style = ACUIDividerStyle.dashedBrown,
    super.key,
  });

  final Color? color;
  final double? thickness;
  final double indent;
  final double endIndent;
  final double? height;
  final ACUIDividerStyle style;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final spec = _DividerSpec.resolve(
      style: style,
      colorOverride: color,
      thicknessOverride: thickness,
      themePrimary: theme.primaryColor,
    );
    return SizedBox(
      height: height ?? spec.height,
      child: Padding(
        padding: EdgeInsets.only(left: indent, right: endIndent),
        child: CustomPaint(
          painter: spec.painter,
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

/// Vertical counterpart of [ACUIDivider].
class ACUIVerticalDivider extends StatelessWidget {
  const ACUIVerticalDivider({
    this.color,
    this.thickness = 2.0,
    this.indent = 0.0,
    this.endIndent = 0.0,
    this.width,
    super.key,
  });

  final Color? color;
  final double thickness;
  final double indent;
  final double endIndent;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return SizedBox(
      width: width ?? thickness,
      child: Padding(
        padding: EdgeInsets.only(top: indent, bottom: endIndent),
        child: ColoredBox(color: color ?? theme.borderLightColor),
      ),
    );
  }
}
