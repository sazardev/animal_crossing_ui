import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Button variants for Animal Crossing UI
enum ACUIButtonVariant {
  /// Primary button with solid background color
  primary,

  /// Secondary button with outlined style
  secondary,

  /// Text button with no background
  text,
}

/// Button sizes for Animal Crossing UI
enum ACUIButtonSize { small, medium, large }

/// A button widget with Animal Crossing style - rounded, flat, and playful.
/// Does not use Material or Cupertino dependencies.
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

  @override
  State<ACUIButton> createState() => _ACUIButtonState();
}

class _ACUIButtonState extends State<ACUIButton> {
  bool _isPressed = false;

  double get _scale => _isPressed ? 0.95 : 1.0;

  EdgeInsets get _padding {
    switch (widget.size) {
      case ACUIButtonSize.small:
        return const EdgeInsets.symmetric(
          horizontal: ACUISpacing.md,
          vertical: ACUISpacing.xs,
        );
      case ACUIButtonSize.medium:
        return const EdgeInsets.symmetric(
          horizontal: ACUISpacing.lg,
          vertical: ACUISpacing.sm,
        );
      case ACUIButtonSize.large:
        return const EdgeInsets.symmetric(
          horizontal: ACUISpacing.xl,
          vertical: ACUISpacing.md,
        );
    }
  }

  double get _borderRadius {
    switch (widget.size) {
      case ACUIButtonSize.small:
        return ACUIBorderRadius.md;
      case ACUIButtonSize.medium:
        return ACUIBorderRadius.lg;
      case ACUIButtonSize.large:
        return ACUIBorderRadius.xl;
    }
  }

  TextStyle get _textStyle {
    switch (widget.size) {
      case ACUIButtonSize.small:
        return ACUITextStyles.labelMedium;
      case ACUIButtonSize.medium:
        return ACUITextStyles.labelLarge;
      case ACUIButtonSize.large:
        return ACUITextStyles.titleMedium;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final isDisabled = widget.disabled || widget.onPressed == null;

    Color backgroundColor;
    Color foregroundColor;

    switch (widget.variant) {
      case ACUIButtonVariant.primary:
        backgroundColor = isDisabled
            ? theme.disabledColor
            : (widget.color ?? theme.primaryColor);
        foregroundColor = widget.textColor ?? theme.surfaceColor;
        break;
      case ACUIButtonVariant.secondary:
        backgroundColor = const Color(0x00000000); // Transparent
        foregroundColor = isDisabled
            ? theme.disabledColor
            : (widget.textColor ?? theme.primaryColor);
        break;
      case ACUIButtonVariant.text:
        backgroundColor = const Color(0x00000000); // Transparent
        foregroundColor = isDisabled
            ? theme.disabledColor
            : (widget.textColor ?? theme.primaryColor);
        break;
    }

    Widget button = Container(
      padding: _padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(_borderRadius),
      ),
      child: DefaultTextStyle(
        style: _textStyle.copyWith(color: foregroundColor),
        textAlign: TextAlign.center,
        child: widget.child,
      ),
    );

    if (widget.fullWidth) {
      button = SizedBox(width: double.infinity, child: button);
    }

    return GestureDetector(
      onTapDown: isDisabled ? null : (_) => setState(() => _isPressed = true),
      onTapUp: isDisabled ? null : (_) => setState(() => _isPressed = false),
      onTapCancel: isDisabled ? null : () => setState(() => _isPressed = false),
      onTap: isDisabled ? null : widget.onPressed,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        child: button,
      ),
    );
  }
}
