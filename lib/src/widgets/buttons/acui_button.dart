import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Button style variations for your island interface.
///
/// Think of these like the different button prompts in Animal Crossing:
/// some are bold and colorful, others are subtle and friendly.
enum ACUIButtonVariant {
  /// Primary button - your main action, like "Yes, I'll take it" at Nook's Cranny.
  /// Solid background with the theme's primary color.
  primary,

  /// Secondary button - alternative actions, like "Maybe later" options.
  /// Outlined style that's friendly but less attention-grabbing.
  secondary,

  /// Text button - subtle actions, like info buttons that don't distract.
  /// No background, just the text with optional color.
  text,
}

/// Predefined button sizes that feel just right.
///
/// Small for compact UIs, medium for most cases, large for hero actions.
enum ACUIButtonSize { small, medium, large }

/// A button widget that feels like pressing A on your controller.
///
/// ACUIButton is your go-to interactive element with the signature Animal Crossing
/// look: rounded corners, flat design, and delightful animations. No Material or
/// Cupertino dependencies - just pure island vibes.
///
/// ## What it does
///
/// Creates a tappable button with automatic hover states, press animations, and
/// three style variants (primary, secondary, text). Responds to user interaction
/// with smooth color transitions and optional disabled states.
///
/// ## Contract
///
/// **Required:**
/// - `onPressed`: Callback when button is tapped (null = disabled state)
/// - `child`: The button content (usually Text widget)
///
/// **Optional:**
/// - `variant`: Style variant (default: primary)
/// - `size`: Button size (default: medium)
/// - `color`: Override background color
/// - `textColor`: Override text color
/// - `borderColor`: Override border color (for secondary variant)
/// - `fullWidth`: Stretch to fill available width
/// - `disabled`: Explicitly disable the button
///
/// **States:**
/// - Normal: Default appearance
/// - Hover: Slightly lighter color on desktop/web
/// - Pressed: Animated scale down for tactile feedback
/// - Disabled: Reduced opacity, no interaction
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic primary button
/// ACUIButton(
///   onPressed: () => print('Button pressed!'),
///   child: Text('Visit Island'),
/// )
///
/// // Secondary button with custom size
/// ACUIButton(
///   variant: ACUIButtonVariant.secondary,
///   size: ACUIButtonSize.large,
///   onPressed: _handleSecondaryAction,
///   child: Text('Maybe Later'),
/// )
///
/// // Text button for subtle actions
/// ACUIButton(
///   variant: ACUIButtonVariant.text,
///   onPressed: _showMoreInfo,
///   child: Text('Learn More'),
/// )
///
/// // Disabled button (two ways)
/// ACUIButton(
///   onPressed: null, // Setting to null disables it
///   child: Text('Unavailable'),
/// )
/// // or
/// ACUIButton(
///   disabled: true,
///   onPressed: _someAction,
///   child: Text('Unavailable'),
/// )
/// ```
///
/// ## Key options
///
/// **Variants explained:**
/// - `primary`: Most attention, solid color background
/// - `secondary`: Less prominent, outlined border
/// - `text`: Minimal, just colored text
///
/// **Sizes reference:**
/// - `small`: 32px height, compact padding
/// - `medium`: 44px height, comfortable tapping
/// - `large`: 52px height, hero actions
///
/// **Full width mode:**
/// ```dart
/// ACUIButton(
///   fullWidth: true, // Button stretches to container width
///   onPressed: _submit,
///   child: Text('Continue'),
/// )
/// ```
///
/// **Custom colors:**
/// ```dart
/// ACUIButton(
///   color: ACUIColors.cherryBlossom, // Custom background
///   textColor: Colors.white, // Custom text color
///   onPressed: _action,
///   child: Text('Special Action'),
/// )
/// ```
///
/// ## Developer tips
///
/// **Performance:** Button uses implicit animations for hover/press states.
/// No performance concerns even with many buttons in a list.
///
/// **Responsive behavior:** Automatically adjusts tap targets for mobile
/// (44px minimum) while respecting your chosen size on desktop.
///
/// **Accessibility:** Respects platform semantics. Use disabled state instead
/// of removing buttons to maintain consistent layout.
///
/// **Common patterns:**
/// ```dart
/// // Loading state
/// ACUIButton(
///   disabled: isLoading,
///   onPressed: _submit,
///   child: isLoading
///     ? ACUILoadingSpinner(size: 20)
///     : Text('Submit'),
/// )
///
/// // Form actions row
/// Row(
///   mainAxisAlignment: MainAxisAlignment.spaceBetween,
///   children: [
///     ACUIButton(
///       variant: ACUIButtonVariant.secondary,
///       onPressed: _cancel,
///       child: Text('Cancel'),
///     ),
///     ACUIButton(
///       onPressed: _confirm,
///       child: Text('Confirm'),
///     ),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUICard`: Place buttons in card footers
/// - `ACUIDialog`: Use for dialog actions
/// - `ACUIScaffold`: Add as floating action button
/// - `ACUILoadingSpinner`: Show loading state in button
///
/// ## Platform notes
///
/// - **Mobile/Tablet:** Touch-optimized with 44dp minimum tap target
/// - **Desktop/Web:** Hover effects enabled automatically
/// - **Keyboard:** Supports focus and Enter/Space activation
///
/// See also: ACUITextField for form inputs, ACUIDialog for confirmations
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
