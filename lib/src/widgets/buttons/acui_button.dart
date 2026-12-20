import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../theme/acui_motion.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_painters.dart';
import '../../utils/acui_shadows.dart';

part 'parts/button_parts.dart';
part 'parts/button_outlined_variants.dart';
part 'parts/button_primary_variants.dart';
part 'parts/button_style.dart';
part 'parts/button_text_variants.dart';

/// Button style variants matching the Animal Island design language.
enum ACUIButtonVariant {
  /// Game button: cream surface with the signature pixel-stacked 3D shadow.
  primary,

  /// Default outlined button with soft elevation shadow.
  secondary,

  /// Dashed outline button for secondary / placeholder actions.
  dashed,

  /// Minimal text button with a soft cream hover background.
  text,

  /// Teal link-style button with no background.
  link,
}

/// Predefined button sizes.
enum ACUIButtonSize { small, medium, large }

/// A tactile Animal Crossing style button.
///
/// Supports primary 3D, secondary, dashed, text and link variants plus
/// `danger`, `ghost`, `loading`, `icon`, `fullWidth` and keyboard activation
/// (Enter / Space with a teal focus ring).
class ACUIButton extends StatefulWidget {
  const ACUIButton({
    required this.onPressed,
    required this.child,
    this.variant = ACUIButtonVariant.primary,
    this.size = ACUIButtonSize.medium,
    this.color,
    this.textColor,
    this.borderColor,
    this.fullWidth = false,
    this.disabled = false,
    this.danger = false,
    this.ghost = false,
    this.loading = false,
    this.icon,
    super.key,
  });

  final VoidCallback? onPressed;
  final Widget child;
  final ACUIButtonVariant variant;
  final ACUIButtonSize size;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final bool fullWidth;
  final bool disabled;
  final bool danger;
  final bool ghost;
  final bool loading;
  final Widget? icon;

  @override
  State<ACUIButton> createState() => _ACUIButtonState();
}

class _ACUIButtonState extends State<ACUIButton> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _isDisabled => widget.disabled || widget.onPressed == null;

  bool get _isLoadingPrimary =>
      widget.loading &&
      widget.variant == ACUIButtonVariant.primary &&
      !widget.ghost;

  bool get _isInteractive => !_isDisabled && !widget.loading;

  void _handleFocusChange(bool focused) {
    if (_focused != focused) setState(() => _focused = focused);
  }

  void _activate() {
    ACUISounds.play(context, ACUISound.tap);
    widget.onPressed?.call();
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    final isActivationKey =
        event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space;
    if (!isActivationKey) return KeyEventResult.ignored;
    if (event is KeyDownEvent) {
      setState(() => _pressed = true);
      return KeyEventResult.handled;
    }
    if (event is KeyUpEvent) {
      setState(() => _pressed = false);
      _activate();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final isDisabled = _isDisabled;
    final resolver = _ButtonStyleResolver(
      theme: theme,
      variant: widget.variant,
      size: widget.size,
      color: widget.color,
      textColor: widget.textColor,
      borderColor: widget.borderColor,
      danger: widget.danger,
      ghost: widget.ghost,
      disabled: isDisabled,
      loading: widget.loading,
      hovered: _hovered,
      pressed: _pressed,
    );
    final metrics = resolver.metrics;
    final visual = resolver.resolve();

    final content = _ButtonContent(
      icon: widget.icon,
      loading: widget.loading,
      foreground: visual.foreground,
      fontSize: metrics.fontSize,
      fullWidth: widget.fullWidth,
      child: widget.child,
    );

    final radius = BorderRadius.circular(metrics.radius);
    final isDashed = widget.variant == ACUIButtonVariant.dashed;
    final animated = AnimatedContainer(
      duration: ACUIAnimations.normal,
      curve: ACUIAnimations.standard,
      height: metrics.height,
      padding: metrics.padding,
      transform: Matrix4.translationValues(0, visual.translateY, 0),
      decoration: BoxDecoration(
        color: visual.background,
        borderRadius: radius,
        border: Border.all(
          color: isDashed ? ACUIReferenceColors.transparent : visual.border,
          width: _isLoadingPrimary ? 4 : 2,
        ),
        boxShadow: visual.shadows,
      ),
      child: content,
    );

    Widget button = isDashed
        ? CustomPaint(
            foregroundPainter: ACUIDashedBorderPainter(
              color: visual.border,
              strokeWidth: 2,
              radius: metrics.radius,
              dashLength: 6,
              gapLength: 4,
            ),
            child: animated,
          )
        : animated;

    if (widget.fullWidth) {
      button = SizedBox(width: double.infinity, child: button);
    }
    button = Opacity(opacity: visual.opacity, child: button);
    if (_focused && _isInteractive) {
      button = CustomPaint(
        foregroundPainter: _FocusRingPainter(
          color: theme.primaryColor,
          radius: metrics.radius + 2,
        ),
        child: button,
      );
    }

    return Semantics(
      button: true,
      enabled: _isInteractive,
      child: Focus(
        canRequestFocus: _isInteractive,
        onFocusChange: _handleFocusChange,
        onKeyEvent: _handleKeyEvent,
        child: MouseRegion(
          cursor: _isDisabled
              ? SystemMouseCursors.forbidden
              : (_isInteractive
                    ? SystemMouseCursors.click
                    : SystemMouseCursors.basic),
          onEnter: (_) {
            if (!_isInteractive) return;
            setState(() => _hovered = true);
            ACUISounds.hover(context);
          },
          onExit: (_) => setState(() {
            _hovered = false;
            _pressed = false;
          }),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: _isInteractive
                ? (_) => setState(() => _pressed = true)
                : null,
            onTapUp: _isInteractive
                ? (_) => setState(() => _pressed = false)
                : null,
            onTapCancel: _isInteractive
                ? () => setState(() => _pressed = false)
                : null,
            onTap: _isInteractive ? _activate : null,
            child: button,
          ),
        ),
      ),
    );
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.child,
    required this.icon,
    required this.loading,
    required this.foreground,
    required this.fontSize,
    required this.fullWidth,
  });

  final Widget child;
  final Widget? icon;
  final bool loading;
  final Color foreground;
  final double fontSize;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final labelStyle = ACUITextStyles.labelLarge.copyWith(
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      letterSpacing: fontSize * 0.02,
      height: 1,
      color: foreground,
    );
    return DefaultTextStyle(
      style: labelStyle,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      child: Row(
        mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (loading) ...[
            _ButtonSpinner(color: foreground, size: fontSize + 4),
            const SizedBox(width: 8),
          ] else if (icon != null) ...[
            icon!,
            const SizedBox(width: 8),
          ],
          Flexible(child: child),
        ],
      ),
    );
  }
}
