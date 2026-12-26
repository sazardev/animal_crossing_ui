import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_palette.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';
import '../../utils/acui_painters.dart';

/// Visual variant for [ACUITag].
enum ACUITagVariant { solid, outlined, dashed, soft }

/// Size of [ACUITag]: heights 24 / 32 / 40.
enum ACUITagSize { small, medium, large }

/// A pill-shaped Animal Island tag in the shared 12-color island palette.
///
/// Matches the reference Tag: solid / outlined / dashed / soft variants,
/// 1.5px borders, optional close button and optional tap handler with
/// keyboard activation and focus feedback.
class ACUITag extends StatefulWidget {
  const ACUITag({
    required this.label,
    this.variant = ACUITagVariant.soft,
    this.size = ACUITagSize.medium,
    this.islandColor,
    this.closable = false,
    this.onClose,
    this.onTap,
    this.disabled = false,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.leading,
    super.key,
  });

  final Widget label;
  final ACUITagVariant variant;
  final ACUITagSize size;
  final ACUIIslandColor? islandColor;
  final bool closable;
  final VoidCallback? onClose;
  final VoidCallback? onTap;
  final bool disabled;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final Widget? leading;

  @override
  State<ACUITag> createState() => _ACUITagState();
}

class _ACUITagState extends State<ACUITag> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;
  bool _closeHovered = false;

  double get _height => switch (widget.size) {
    ACUITagSize.small => 24,
    ACUITagSize.medium => 32,
    ACUITagSize.large => 40,
  };

  EdgeInsets get _padding => switch (widget.size) {
    ACUITagSize.small => const EdgeInsets.symmetric(horizontal: 10),
    ACUITagSize.medium => const EdgeInsets.symmetric(horizontal: 12),
    ACUITagSize.large => const EdgeInsets.symmetric(horizontal: 16),
  };

  double get _fontSize => switch (widget.size) {
    ACUITagSize.small => 12,
    ACUITagSize.medium => 14,
    ACUITagSize.large => 16,
  };

  bool get _showClose => widget.closable || widget.onClose != null;

  void _activate() {
    if (widget.disabled) return;
    ACUISounds.play(context, ACUISound.tap);
    widget.onTap?.call();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || widget.onTap == null || widget.disabled) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      _activate();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final tone = widget.islandColor;
    Color background;
    Color foreground;
    Color border;

    switch (widget.variant) {
      case ACUITagVariant.solid:
        background = tone?.tagSolid ?? theme.contentColor;
        foreground = tone?.tagOnSolid ?? ACUIReferenceColors.tagNeutralInk;
        border = tone?.tagSolid ?? ACUIReferenceColors.tagNeutralBorder;
      case ACUITagVariant.outlined:
        background = ACUIReferenceColors.transparent;
        foreground = tone?.solid ?? ACUIReferenceColors.tagNeutralInk;
        border = tone?.solid ?? theme.borderColor;
      case ACUITagVariant.dashed:
        background = ACUIReferenceColors.transparent;
        foreground = tone?.solid ?? ACUIReferenceColors.tagNeutralInk;
        border = tone?.solid ?? theme.borderColor;
      case ACUITagVariant.soft:
        background = tone?.tagSoftBackground ?? ACUIColors.backgroundSoftTag;
        foreground = tone?.tagSoftText ?? ACUIReferenceColors.tagNeutralInk;
        border = ACUIReferenceColors.transparent;
    }

    background = widget.backgroundColor ?? background;
    foreground = widget.textColor ?? foreground;
    border = widget.borderColor ?? border;

    final radius = _height / 2;
    final isDashed = widget.variant == ACUITagVariant.dashed;
    final interactive = widget.onTap != null && !widget.disabled;
    final closeBg = ACUIReferenceColors.black.withValues(
      alpha: _closeHovered ? 0.18 : 0.08,
    );

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.leading != null) ...[
          widget.leading!,
          const SizedBox(width: 4),
        ],
        DefaultTextStyle(
          style: ACUITextStyles.labelMedium.copyWith(
            fontSize: _fontSize,
            fontWeight: FontWeight.w600,
            height: 1,
            color: foreground,
          ),
          child: widget.label,
        ),
        if (_showClose) ...[
          const SizedBox(width: 2),
          Semantics(
            button: true,
            enabled: !widget.disabled,
            label: 'Remove tag',
            child: MouseRegion(
              cursor: widget.disabled
                  ? SystemMouseCursors.forbidden
                  : SystemMouseCursors.click,
              onEnter: (_) => setState(() => _closeHovered = true),
              onExit: (_) => setState(() => _closeHovered = false),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.disabled
                    ? null
                    : () {
                        ACUISounds.play(context, ACUISound.tap);
                        widget.onClose?.call();
                      },
                child: SizedBox(
                  width: 18,
                  height: 18,
                  child: Center(
                    child: Container(
                      width: 16,
                      height: 16,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: closeBg,
                        shape: BoxShape.circle,
                      ),
                      child: ExcludeSemantics(
                        child: Text(
                          '×',
                          style: TextStyle(
                            fontFamily: ACUITextStyles.fontFamily,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            height: 1,
                            color: foreground,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );

    Widget tag = AnimatedContainer(
      duration: ACUIAnimations.normal,
      curve: ACUIAnimations.standard,
      height: _height,
      padding: _padding,
      transform: Matrix4.translationValues(
        0,
        interactive && _hovered && !_pressed ? -1 : 0,
        0,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: isDashed ? ACUIReferenceColors.transparent : border,
          width: 1.5,
        ),
        boxShadow: interactive && _hovered
            ? [
                const BoxShadow(
                  color: ACUIReferenceColors.tagHoverShadow,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: content,
    );

    if (isDashed) {
      tag = CustomPaint(
        foregroundPainter: ACUIDashedBorderPainter(
          color: border,
          strokeWidth: 1.5,
          radius: radius,
          dashLength: 4,
          gapLength: 3,
        ),
        child: tag,
      );
    }

    if (interactive) {
      tag = Semantics(
        button: true,
        enabled: true,
        child: Focus(
          canRequestFocus: true,
          onFocusChange: (focused) => setState(() => _focused = focused),
          onKeyEvent: _handleKey,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) {
              setState(() => _hovered = true);
              ACUISounds.hover(context);
            },
            onExit: (_) => setState(() {
              _hovered = false;
              _pressed = false;
            }),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              onTap: _activate,
              child: tag,
            ),
          ),
        ),
      );
    }

    if (_focused && interactive) {
      tag = CustomPaint(
        foregroundPainter: _TagFocusRing(
          color: ACUIColors.focusYellow,
          radius: radius,
        ),
        child: tag,
      );
    }

    if (widget.disabled) {
      return Opacity(opacity: 0.5, child: tag);
    }
    return tag;
  }
}

class _TagFocusRing extends CustomPainter {
  const _TagFocusRing({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-3, -3, size.width + 6, size.height + 6),
      Radius.circular(radius + 3),
    );
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_TagFocusRing oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
