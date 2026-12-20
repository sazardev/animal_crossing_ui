import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';

/// Footer button used inside modals and alerts: a 40px pill with 2px warm
/// border and 18px label. The primary variant is filled with focus yellow.
class ACUIModalButton extends StatefulWidget {
  const ACUIModalButton({
    required this.label,
    required this.onPressed,
    this.primary = false,
    this.color,
    this.textColor,
    this.borderColor,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool primary;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;

  @override
  State<ACUIModalButton> createState() => _ACUIModalButtonState();
}

class _ACUIModalButtonState extends State<ACUIModalButton> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _enabled => widget.onPressed != null;

  void _activate() {
    if (!_enabled) return;
    ACUISounds.play(context, ACUISound.tap);
    widget.onPressed!.call();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || !_enabled) return KeyEventResult.ignored;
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
    final background = _resolveBackground();
    final border = _resolveBorder();
    final effectiveText =
        widget.textColor ??
        (widget.primary || widget.color != null
            ? acuiForegroundOn(
                background,
                light: ACUIReferenceColors.white,
              )
            : ACUIColors.textBody);

    Widget button = AnimatedContainer(
      duration: ACUIAnimations.fast,
      curve: ACUIAnimations.standard,
      transform: Matrix4.translationValues(0, _pressed ? 1 : 0, 0),
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: border, width: 2),
      ),
      child: Text(
        widget.label,
        style: ACUITextStyles.labelLarge.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          height: 1,
          color: effectiveText,
        ),
      ),
    );

    if (_focused && _enabled) {
      button = CustomPaint(
        foregroundPainter: _ModalButtonFocusRing(
          color: theme.primaryColor,
          radius: 40,
        ),
        child: button,
      );
    }

    return Semantics(
      button: true,
      enabled: _enabled,
      child: Focus(
        canRequestFocus: _enabled,
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: _handleKey,
        child: MouseRegion(
          cursor: _enabled
              ? SystemMouseCursors.click
              : SystemMouseCursors.forbidden,
          onEnter: (_) {
            if (!_enabled) return;
            setState(() => _hovered = true);
            ACUISounds.hover(context);
          },
          onExit: (_) => setState(() {
            _hovered = false;
            _pressed = false;
          }),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
            onTapUp: _enabled ? (_) => setState(() => _pressed = false) : null,
            onTapCancel: _enabled
                ? () => setState(() => _pressed = false)
                : null,
            onTap: _enabled ? _activate : null,
            child: Opacity(opacity: _enabled ? 1 : 0.5, child: button),
          ),
        ),
      ),
    );
  }

  Color _resolveBackground() {
    if (widget.color != null) return widget.color!;
    if (!widget.primary) {
      return _hovered
          ? ACUIColors.textBody.withValues(alpha: 0.08)
          : ACUIReferenceColors.transparent;
    }
    return _hovered
        ? ACUIColors.focusYellow.withValues(alpha: 0.85)
        : ACUIColors.focusYellow;
  }

  Color _resolveBorder() {
    if (widget.borderColor != null) return widget.borderColor!;
    if (widget.primary) {
      return _hovered
          ? ACUIColors.focusYellow.withValues(alpha: 0.85)
          : ACUIColors.focusYellow;
    }
    return ACUIColors.textBody.withValues(alpha: _hovered ? 0.6 : 0.3);
  }
}

class _ModalButtonFocusRing extends CustomPainter {
  const _ModalButtonFocusRing({required this.color, required this.radius});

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
  bool shouldRepaint(_ModalButtonFocusRing oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
