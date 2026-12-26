import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_theme_data.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_shadows.dart';
import '../common/acui_hover_builder.dart';
import 'acui_menu_models.dart';

export 'acui_menu_models.dart';
export 'acui_menu_route.dart';

/// Floating cream context menu positioned at [position].
class ACUIMenu<T> extends StatelessWidget {
  const ACUIMenu({required this.items, required this.position, super.key});

  final List<ACUIMenuItem<T>> items;
  final Offset position;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: () {
              ACUISounds.play(context, ACUISound.close);
              Navigator.of(context).pop();
            },
            child: const SizedBox.expand(),
          ),
        ),
        Positioned(
          left: position.dx,
          top: position.dy,
          child: Focus(
            autofocus: true,
            onKeyEvent: (node, event) {
              if (event is KeyDownEvent &&
                  event.logicalKey == LogicalKeyboardKey.escape) {
                Navigator.of(context).pop();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: Container(
              constraints: const BoxConstraints(minWidth: 200, maxWidth: 300),
              decoration: BoxDecoration(
                color: theme.contentColor,
                borderRadius: BorderRadius.circular(
                  ACUIBorderRadius.referenceSm,
                ),
                border: Border.all(color: theme.borderColor, width: 2),
                boxShadow: ACUIShadows.lg,
              ),
              clipBehavior: Clip.antiAlias,
              child: IntrinsicWidth(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final item in items)
                      _MenuItemTile<T>(item: item, theme: theme),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MenuItemTile<T> extends StatelessWidget {
  const _MenuItemTile({required this.item, required this.theme});

  final ACUIMenuItem<T> item;
  final ACUIThemeData theme;

  @override
  Widget build(BuildContext context) {
    return ACUIHoverBuilder(
      builder: (context, hovered) {
        final color = hovered
            ? ACUIReferenceColors.sidebarInk
            : theme.bodyTextColor;
        void activate() {
          ACUISounds.play(context, ACUISound.select);
          Navigator.of(context).pop(item.value);
          item.onTap?.call();
        }

        return Semantics(
          button: true,
          child: Focus(
            onKeyEvent: (node, event) {
              if (event is KeyDownEvent &&
                  (event.logicalKey == LogicalKeyboardKey.enter ||
                      event.logicalKey == LogicalKeyboardKey.space)) {
                activate();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: activate,
              child: AnimatedContainer(
                duration: ACUIAnimations.fast,
                curve: ACUIAnimations.standard,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 11,
                ),
                color: hovered ? ACUIColors.sidebarHover : null,
                child: Row(
                  children: [
                    if (item.leading != null) ...[
                      item.leading!,
                      const SizedBox(width: ACUISpacing.sm),
                    ],
                    Expanded(
                      child: Text(
                        item.label,
                        style: ACUITextStyles.bodyMedium.copyWith(color: color),
                      ),
                    ),
                    if (item.trailing != null) ...[
                      const SizedBox(width: ACUISpacing.sm),
                      item.trailing!,
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
