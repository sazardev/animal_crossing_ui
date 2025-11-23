import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_spacing.dart';
import '../../utils/acui_border_radius.dart';

/// Text speed for the typing animation
enum TextSpeed { slow, normal, fast }

/// A dialog box widget with Animal Crossing style - typing text animation! 💬
/// Just like the character dialogs in the game!
class ACUIDialogBox extends StatefulWidget {
  const ACUIDialogBox({
    required this.message,
    this.character,
    this.characterColor,
    this.textSpeed = TextSpeed.normal,
    this.onComplete,
    this.backgroundColor,
    this.textColor,
    this.showCursor = true,
    super.key,
  });

  final String message;
  final String? character;
  final Color? characterColor;
  final TextSpeed textSpeed;
  final VoidCallback? onComplete;
  final Color? backgroundColor;
  final Color? textColor;
  final bool showCursor;

  @override
  State<ACUIDialogBox> createState() => _ACUIDialogBoxState();
}

class _ACUIDialogBoxState extends State<ACUIDialogBox>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _visibleCharacters = 0;
  bool _isComplete = false;

  @override
  void initState() {
    super.initState();
    final duration = _getDuration();
    _controller = AnimationController(duration: duration, vsync: this)
      ..addListener(() {
        final newVisible = (widget.message.length * _controller.value).floor();
        if (newVisible != _visibleCharacters) {
          setState(() {
            _visibleCharacters = newVisible;
          });
        }
        if (_controller.value >= 1.0 && !_isComplete) {
          _isComplete = true;
          widget.onComplete?.call();
        }
      });

    _controller.forward();
  }

  Duration _getDuration() {
    final baseSpeed = switch (widget.textSpeed) {
      TextSpeed.slow => 80,
      TextSpeed.normal => 50,
      TextSpeed.fast => 30,
    };
    return Duration(milliseconds: widget.message.length * baseSpeed);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor =
        widget.backgroundColor ?? theme.surfaceColor;
    final effectiveTextColor = widget.textColor ?? theme.textColor;
    final effectiveCharacterColor = widget.characterColor ?? theme.primaryColor;

    final visibleText = widget.message.substring(
      0,
      _visibleCharacters.clamp(0, widget.message.length),
    );

    final showCursor =
        widget.showCursor && (_controller.value * 10).floor() % 2 == 0;

    return Container(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.character != null) ...[
            Text(
              widget.character!,
              style: ACUITextStyles.titleMedium.copyWith(
                color: effectiveCharacterColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: ACUISpacing.sm),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '$visibleText${showCursor && !_isComplete ? '▌' : ''}',
                  style: ACUITextStyles.bodyLarge.copyWith(
                    color: effectiveTextColor,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
