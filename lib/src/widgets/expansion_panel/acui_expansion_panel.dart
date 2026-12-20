import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_painters.dart';

/// An accordion-style panel matching the Animal Island "Collapse" card:
/// cream surface, 2px tan border, 18px corners, teal circular caret that
/// rotates 180° and a smooth 300ms content reveal.
class ACUIExpansionPanel extends StatefulWidget {
  const ACUIExpansionPanel({
    required this.title,
    required this.content,
    this.subtitle,
    this.initiallyExpanded = false,
    this.onExpansionChanged,
    this.margin = const EdgeInsets.only(bottom: 12),
    this.enabled = true,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget content;
  final bool initiallyExpanded;
  final ValueChanged<bool>? onExpansionChanged;
  final EdgeInsets margin;
  final bool enabled;

  @override
  State<ACUIExpansionPanel> createState() => _ACUIExpansionPanelState();
}

class _ACUIExpansionPanelState extends State<ACUIExpansionPanel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );
  late final Animation<double> _expandAnimation = CurvedAnimation(
    parent: _controller,
    curve: ACUIAnimations.standard,
  );
  late bool _isExpanded;
  bool _hovered = false;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    if (_isExpanded) _controller.value = 1;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (!widget.enabled) return;
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
    ACUISounds.play(
      context,
      _isExpanded ? ACUISound.open : ACUISound.close,
    );
    widget.onExpansionChanged?.call(_isExpanded);
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || !widget.enabled) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      _toggle();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    Widget header = MouseRegion(
      cursor: widget.enabled
          ? SystemMouseCursors.click
          : SystemMouseCursors.forbidden,
      onEnter: (_) {
        setState(() => _hovered = true);
        if (widget.enabled) ACUISounds.hover(context);
      },
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.enabled ? _toggle : null,
        child: AnimatedContainer(
          duration: ACUIAnimations.fast,
          curve: ACUIAnimations.standard,
          color: _hovered && widget.enabled
              ? theme.secondaryBackgroundColor.withValues(alpha: 0.45)
              : ACUIReferenceColors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _hovered && widget.enabled
                      ? theme.primaryActiveColor
                      : theme.primaryColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: theme.primaryColor.withValues(alpha: 0.3),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) {
                    return CustomPaint(
                      size: const Size(16, 16),
                      painter: ACUICaretPainter(
                        color: ACUIReferenceColors.white,
                        strokeWidth: 2.4,
                        progress: _controller.value,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.title,
                      style: ACUITextStyles.titleMedium.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                        color: theme.textColor,
                      ),
                    ),
                    if (widget.subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        widget.subtitle!,
                        style: ACUITextStyles.bodySmall.copyWith(
                          color: theme.textMutedColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (_focused && widget.enabled) {
      header = CustomPaint(
        foregroundPainter: _PanelFocusRing(color: theme.primaryColor),
        child: header,
      );
    }

    return Container(
      margin: widget.margin,
      decoration: BoxDecoration(
        color: theme.backgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.collapse),
        border: Border.all(color: theme.borderColor, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Opacity(
        opacity: widget.enabled ? 1 : 0.6,
        child: Column(
          children: [
            Semantics(
              button: true,
              expanded: _isExpanded,
              enabled: widget.enabled,
              child: Focus(
                canRequestFocus: widget.enabled,
                onFocusChange: (focused) => setState(() => _focused = focused),
                onKeyEvent: _handleKey,
                child: header,
              ),
            ),
            SizeTransition(
              sizeFactor: _expandAnimation,
              // ignore: deprecated_member_use - Kept for Flutter >=3.0 compatibility.
              axisAlignment: -1,
              child: ExcludeSemantics(
                excluding: !_isExpanded,
                child: IgnorePointer(
                  ignoring: !_isExpanded,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: DefaultTextStyle(
                        style: ACUITextStyles.bodyMedium.copyWith(
                          fontSize: 14,
                          height: 1.7,
                          color: theme.textSecondaryColor,
                        ),
                        child: widget.content,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PanelFocusRing extends CustomPainter {
  const _PanelFocusRing({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(2, 2, size.width - 4, size.height - 4),
      const Radius.circular(ACUIBorderRadius.collapse - 2),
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
  bool shouldRepaint(_PanelFocusRing oldDelegate) => oldDelegate.color != color;
}
