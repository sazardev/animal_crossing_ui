import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../../core/acui_app.dart';
import '../../../feedback/acui_sound.dart';
import '../../../feedback/acui_sound_scope.dart';
import '../../../theme/acui_colors.dart';
import '../../../theme/acui_reference_tokens.dart';
import '../../../theme/acui_text_styles.dart';
import '../../../theme/acui_motion.dart';
import '../../common/acui_hover_builder.dart';
import '../acui_drawer_models.dart';

/// Renders a section title (optional), its items and spacing.
class DrawerSectionView extends StatelessWidget {
  const DrawerSectionView({required this.section, super.key});

  final ACUIDrawerSection section;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (section.title != null) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Text(
              section.title!,
              style: ACUITextStyles.labelSmall.copyWith(
                color: theme.textSecondaryColor,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        for (final item in section.items) _DrawerItemTile(item: item),
      ],
    );
  }
}

class _DrawerItemTile extends StatefulWidget {
  const _DrawerItemTile({required this.item});

  final ACUIDrawerItem item;

  @override
  State<_DrawerItemTile> createState() => _DrawerItemTileState();
}

class _DrawerItemTileState extends State<_DrawerItemTile> {
  bool _focused = false;

  void _activate() {
    final onTap = widget.item.onTap;
    if (onTap == null) return;
    ACUISounds.play(context, ACUISound.select);
    onTap();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || widget.item.onTap == null) {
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
    final item = widget.item;
    final theme = ACUITheme.of(context);
    final selected = item.isSelected;
    final interactive = item.onTap != null;
    return ACUIHoverBuilder(
      enabled: interactive,
      cursor: interactive ? SystemMouseCursors.click : SystemMouseCursors.basic,
      builder: (context, hovered) {
        final titleColor = selected
            ? ACUIReferenceColors.sidebarInk
            : (hovered ? theme.textColor : theme.bodyTextColor);
        final fill = selected
            ? ACUIColors.sidebarActive
            : (hovered
                  ? ACUIColors.sidebarHover.withValues(alpha: 0.75)
                  : ACUIReferenceColors.transparent);
        Widget tile = AnimatedContainer(
          duration: ACUIAnimations.fast,
          curve: ACUIAnimations.standard,
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              if (item.leading != null) ...[
                IconTheme(
                  data: IconThemeData(
                    color: selected
                        ? ACUIReferenceColors.sidebarInk
                        : theme.textMutedColor,
                    size: 20,
                  ),
                  child: item.leading!,
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.title,
                      style: ACUITextStyles.labelLarge.copyWith(
                        fontSize: 14,
                        color: titleColor,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                    if (item.subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        item.subtitle!,
                        style: ACUITextStyles.bodySmall.copyWith(
                          color: selected
                              ? ACUIReferenceColors.sidebarInkMuted
                              : theme.textMutedColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (item.trailing != null) ...[
                const SizedBox(width: 10),
                item.trailing!,
              ],
            ],
          ),
        );
        if (_focused && interactive) {
          tile = CustomPaint(
            foregroundPainter: _DrawerFocusRing(color: theme.primaryColor),
            child: tile,
          );
        }
        return MergeSemantics(
          child: Semantics(
            button: interactive,
            selected: selected,
            enabled: interactive,
            child: Focus(
              canRequestFocus: interactive,
              onFocusChange: (focused) => setState(() => _focused = focused),
              onKeyEvent: _handleKey,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: interactive ? _activate : null,
                child: tile,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _DrawerFocusRing extends CustomPainter {
  const _DrawerFocusRing({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-2, -2, size.width + 4, size.height - 4),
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
  bool shouldRepaint(_DrawerFocusRing oldDelegate) =>
      oldDelegate.color != color;
}
