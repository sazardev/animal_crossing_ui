import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';
import '../../utils/acui_painters.dart';

/// Shared visual for [ACUICheckbox] and [ACUIRadio]: a circular cream box
/// with a 2px tan border, mint fill when selected, white animated checkmark
/// and a six-dot splash burst on selection.
class ACUISelectionBox extends StatefulWidget {
  const ACUISelectionBox({
    required this.selected,
    required this.onChanged,
    this.size = 22.0,
    this.activeColor,
    this.activeBorderColor,
    this.inactiveColor,
    this.inactiveBorderColor,
    this.checkColor,
    this.showSplash = true,
    this.isRadio = false,
    this.semanticLabel,
    this.excludeSemantics = false,
    super.key,
  });

  final bool selected;
  final VoidCallback? onChanged;
  final double size;
  final Color? activeColor;
  final Color? activeBorderColor;
  final Color? inactiveColor;
  final Color? inactiveBorderColor;
  final Color? checkColor;
  final bool showSplash;

  /// Radio semantics (mutually exclusive group) and its amber focus color.
  final bool isRadio;
  final String? semanticLabel;

  /// When true the visual box skips its semantics wrapper; the parent row
  /// (checkbox/radio with label) provides a single merged accessible node.
  final bool excludeSemantics;

  @override
  State<ACUISelectionBox> createState() => _ACUISelectionBoxState();
}

class _ACUISelectionBoxState extends State<ACUISelectionBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _splashController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
  );
  bool _hovered = false;
  bool _focused = false;

  @override
  void didUpdateWidget(ACUISelectionBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected && !oldWidget.selected && widget.showSplash) {
      _splashController.forward(from: 0);
    }
    if (!widget.selected && _splashController.isAnimating) {
      _splashController.stop();
      _splashController.value = 0;
    }
  }

  @override
  void dispose() {
    _splashController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.onChanged == null) return;
    widget.onChanged!();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final size = widget.size;
    final enabled = widget.onChanged != null;
    final fill = widget.activeColor ?? theme.primaryColor;
    final activeBorder =
        widget.activeBorderColor ??
        (widget.activeColor == null
            ? theme.primaryActiveColor
            : acuiDarken(fill, 0.18));
    final inactiveFill = widget.inactiveColor ?? theme.contentColor;
    final inactiveBorder =
        widget.inactiveBorderColor ??
        (_hovered && enabled ? theme.primaryColor : theme.borderColor);
    const disabledBorder = ACUIColors.shadowInput;
    final checkColor = widget.checkColor ?? ACUIReferenceColors.white;
    final double strokeWidth = (size * 3 / 22).clamp(2.0, 4.0);
    final focusColor = widget.isRadio ? ACUIColors.warning : theme.focusColor;

    final box = AnimatedContainer(
      duration: ACUIAnimations.normal,
      curve: ACUIAnimations.standard,
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: enabled
            ? (widget.selected ? fill : inactiveFill)
            : theme.disabledColor,
        border: Border.all(
          color: enabled
              ? (widget.selected ? activeBorder : inactiveBorder)
              : disabledBorder,
          width: 2,
        ),
      ),
      child: widget.selected
          ? TweenAnimationBuilder<double>(
              key: ValueKey(widget.selected),
              tween: Tween<double>(begin: 0, end: 1),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              builder: (context, progress, _) {
                return CustomPaint(
                  painter: ACUICheckPainter(
                    color: enabled ? checkColor : theme.textDisabledColor,
                    progress: progress,
                    strokeWidth: strokeWidth,
                  ),
                );
              },
            )
          : null,
    );

    Widget result = Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        if (widget.showSplash)
          AnimatedBuilder(
            animation: _splashController,
            builder: (context, _) {
              return CustomPaint(
                size: Size.square(size),
                painter: ACUISplashPainter(
                  color: fill,
                  progress: _splashController.value,
                ),
              );
            },
          ),
        box,
      ],
    );

    if (_focused && enabled) {
      result = CustomPaint(
        foregroundPainter: _SelectionFocusRing(
          color: focusColor,
          radius: size / 2,
        ),
        child: result,
      );
    }

    final Widget interactive = Focus(
      canRequestFocus: enabled,
      onFocusChange: (focused) => setState(() => _focused = focused),
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.space ||
                event.logicalKey == LogicalKeyboardKey.enter)) {
          _handleTap();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: MouseRegion(
        cursor: enabled
            ? SystemMouseCursors.click
            : SystemMouseCursors.forbidden,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _handleTap,
          child: Opacity(opacity: enabled ? 1 : 0.55, child: result),
        ),
      ),
    );
    if (widget.excludeSemantics) return interactive;
    return Semantics(
      checked: widget.selected,
      inMutuallyExclusiveGroup: widget.isRadio,
      enabled: enabled,
      label: widget.semanticLabel,
      child: interactive,
    );
  }
}

class _SelectionFocusRing extends CustomPainter {
  const _SelectionFocusRing({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      radius + 3,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_SelectionFocusRing oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}

/// Optional label helper shared by Checkbox / Radio rows.
class ACUISelectionLabel extends StatelessWidget {
  const ACUISelectionLabel({
    required this.label,
    required this.selected,
    required this.enabled,
    this.style,
    super.key,
  });

  final Widget label;
  final bool selected;
  final bool enabled;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final base = style ?? ACUITextStyles.bodyMedium;
    final color = !enabled
        ? theme.textDisabledColor
        : selected
        ? theme.textColor
        : theme.bodyTextColor;
    return DefaultTextStyle(
      style: base.copyWith(
        color: color,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.01 * (base.fontSize ?? 14),
      ),
      child: label,
    );
  }
}
