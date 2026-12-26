import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';

part 'parts/dialog_box_parts.dart';
part 'parts/dialog_box_style.dart';

/// Typing speed presets for [ACUIDialogBox].
enum TextSpeed { slow, normal, fast }

/// The classic Animal Crossing speech box: cream parchment panel with a thick
/// brown border, pixel-stacked 3D shadow, pill name ribbon and typewriter text
/// with a bouncing continue indicator.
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
    this.onTap,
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
  final VoidCallback? onTap;

  @override
  State<ACUIDialogBox> createState() => _ACUIDialogBoxState();
}

class _ACUIDialogBoxState extends State<ACUIDialogBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  int _visibleCharacters = 0;
  bool _isComplete = false;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: _durationFor(widget.message),
      vsync: this,
    )..addListener(_onTick);
    _controller.forward();
  }

  @override
  void didUpdateWidget(ACUIDialogBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.message != widget.message ||
        oldWidget.textSpeed != widget.textSpeed) {
      _controller.duration = _durationFor(widget.message);
      _visibleCharacters = 0;
      _isComplete = false;
      _controller.forward(from: 0);
    }
  }

  Duration _durationFor(String message) {
    final baseSpeed = switch (widget.textSpeed) {
      TextSpeed.slow => 80,
      TextSpeed.normal => 50,
      TextSpeed.fast => 30,
    };
    final milliseconds = message.length * baseSpeed;
    return Duration(milliseconds: milliseconds.clamp(1, 1 << 31));
  }

  void _onTick() {
    final total = widget.message.length;
    final newVisible = (total * _controller.value).floor().clamp(0, total);
    if (newVisible != _visibleCharacters) {
      setState(() => _visibleCharacters = newVisible);
    }
    if (_controller.value >= 1.0 && !_isComplete) {
      _isComplete = true;
      widget.onComplete?.call();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    ACUISounds.play(context, ACUISound.tap);
    if (!_isComplete) {
      _controller.value = 1;
    } else {
      widget.onTap?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final colors = _DialogBoxColors.resolve(widget: widget, theme: theme);
    final visibleText = widget.message.substring(
      0,
      _visibleCharacters.clamp(0, widget.message.length),
    );

    final box = Container(
      padding: EdgeInsets.fromLTRB(
        24,
        widget.character != null ? 26 : 20,
        24,
        18,
      ),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.card),
        border: Border.all(color: colors.border, width: 3),
        boxShadow: [
          BoxShadow(color: colors.shadow, offset: const Offset(0, 5)),
          if (_focused)
            BoxShadow(
              color: theme.focusColor,
              spreadRadius: 2,
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            visibleText,
            style: ACUITextStyles.bodyLarge.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.6,
              color: colors.text,
            ),
          ),
          if (widget.showCursor)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Align(
                alignment: Alignment.centerRight,
                child: _DialogContinueIndicator(complete: _isComplete),
              ),
            ),
        ],
      ),
    );

    final content = widget.character == null
        ? box
        : Stack(
            clipBehavior: Clip.none,
            children: [
              Padding(padding: const EdgeInsets.only(top: 14), child: box),
              Positioned(
                left: 22,
                top: 0,
                child: _DialogNameRibbon(
                  character: widget.character!,
                  colors: colors,
                ),
              ),
            ],
          );

    final semanticLabel = widget.character == null
        ? widget.message
        : '${widget.character}: ${widget.message}';
    return Semantics(
      container: true,
      button: true,
      label: semanticLabel,
      onTap: _handleTap,
      child: ExcludeSemantics(
        child: Focus(
          onFocusChange: (focused) => setState(() => _focused = focused),
          onKeyEvent: (node, event) {
            if (event is KeyDownEvent &&
                (event.logicalKey == LogicalKeyboardKey.enter ||
                    event.logicalKey == LogicalKeyboardKey.space)) {
              _handleTap();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _handleTap,
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}
