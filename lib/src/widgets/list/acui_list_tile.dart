import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../theme/acui_motion.dart';
import '../common/acui_hover_builder.dart';

/// A tappable Animal Island list row with optional leading, title, subtitle
/// and trailing widgets. Supports hover feedback, soft blue selection,
/// keyboard activation and clear semantics.
class ACUIListTile extends StatefulWidget {
  const ACUIListTile({
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.backgroundColor,
    this.selected = false,
    this.selectedColor,
    this.enabled = true,
    super.key,
  });

  final Widget? leading;
  final Widget? title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final Color? backgroundColor;
  final bool selected;
  final Color? selectedColor;
  final bool enabled;

  @override
  State<ACUIListTile> createState() => _ACUIListTileState();
}

class _ACUIListTileState extends State<ACUIListTile> {
  bool _focused = false;

  bool get _interactive => widget.onTap != null && widget.enabled;

  Color _resolveFill(ACUIThemeData theme, bool hovered) {
    if (widget.backgroundColor != null) return widget.backgroundColor!;
    if (widget.selected) {
      return widget.selectedColor ?? ACUIColors.sidebarActive;
    }
    if (hovered && _interactive) {
      return theme.secondaryBackgroundColor.withValues(alpha: 0.65);
    }
    return ACUIReferenceColors.transparent;
  }

  Color _resolveTitleColor(ACUIThemeData theme) {
    if (!widget.enabled) return theme.textDisabledColor;
    return widget.selected
        ? ACUIReferenceColors.sidebarInk
        : theme.bodyTextColor;
  }

  Color _resolveSubtitleColor(ACUIThemeData theme) {
    if (!widget.enabled) return theme.textDisabledColor;
    return widget.selected
        ? ACUIReferenceColors.sidebarInkMuted
        : theme.textSecondaryColor;
  }

  void _activate() {
    if (!_interactive) return;
    ACUISounds.play(context, ACUISound.select);
    widget.onTap!.call();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || !_interactive) return KeyEventResult.ignored;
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
    final titleColor = _resolveTitleColor(theme);
    final subtitleColor = _resolveSubtitleColor(theme);

    return ACUIHoverBuilder(
      enabled: _interactive,
      cursor: _interactive
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      builder: (context, hovered) {
        Widget tile = AnimatedContainer(
          duration: ACUIAnimations.fast,
          curve: ACUIAnimations.standard,
          padding: widget.padding,
          decoration: BoxDecoration(
            color: _resolveFill(theme, hovered),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              if (widget.leading != null) ...[
                widget.leading!,
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.title != null)
                      DefaultTextStyle(
                        style: ACUITextStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.w600,
                          color: titleColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        child: widget.title!,
                      ),
                    if (widget.subtitle != null) ...[
                      const SizedBox(height: 2),
                      DefaultTextStyle(
                        style: ACUITextStyles.bodySmall.copyWith(
                          color: subtitleColor,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        child: widget.subtitle!,
                      ),
                    ],
                  ],
                ),
              ),
              if (widget.trailing != null) ...[
                const SizedBox(width: 12),
                widget.trailing!,
              ],
            ],
          ),
        );
        if (_focused && _interactive) {
          tile = CustomPaint(
            foregroundPainter: _ListTileFocusRing(color: theme.primaryColor),
            child: tile,
          );
        }
        final content = Semantics(
          button: widget.onTap != null,
          enabled: widget.enabled,
          selected: widget.selected,
          child: Focus(
            canRequestFocus: _interactive,
            onFocusChange: (focused) => setState(() => _focused = focused),
            onKeyEvent: _handleKey,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _interactive ? _activate : null,
              child: Opacity(
                opacity: widget.enabled ? 1 : 0.6,
                child: tile,
              ),
            ),
          ),
        );
        return MergeSemantics(child: content);
      },
    );
  }
}

class _ListTileFocusRing extends CustomPainter {
  const _ListTileFocusRing({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-2, -2, size.width + 4, size.height + 4),
      const Radius.circular(14),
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
  bool shouldRepaint(_ListTileFocusRing oldDelegate) =>
      oldDelegate.color != color;
}
