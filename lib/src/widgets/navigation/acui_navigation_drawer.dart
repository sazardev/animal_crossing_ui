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

/// Sidebar navigation drawer in the cream Animal Island style.
class ACUINavigationDrawer extends StatelessWidget {
  const ACUINavigationDrawer({
    required this.children,
    this.header,
    this.footer,
    this.backgroundColor,
    this.width = 280,
    super.key,
  });

  final List<Widget> children;
  final Widget? header;
  final Widget? footer;
  final Color? backgroundColor;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: backgroundColor ?? theme.contentColor,
        border: Border(
          right: BorderSide(color: theme.borderLightColor, width: 2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ?header,
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
          if (footer != null) ...[
            Container(height: 2, color: theme.borderLightColor),
            ?footer,
          ],
        ],
      ),
    );
  }
}

/// A sidebar row with soft blue selected state (`#B7C6E5`) and hover tint
/// (`#D6DFF0`).
class ACUINavigationDrawerItem extends StatefulWidget {
  const ACUINavigationDrawerItem({
    required this.label,
    required this.onTap,
    this.icon,
    this.selected = false,
    super.key,
  });

  final String label;
  final VoidCallback onTap;
  final Widget? icon;
  final bool selected;

  @override
  State<ACUINavigationDrawerItem> createState() =>
      _ACUINavigationDrawerItemState();
}

class _ACUINavigationDrawerItemState extends State<ACUINavigationDrawerItem> {
  bool _focused = false;

  void _activate() {
    ACUISounds.play(context, ACUISound.select);
    widget.onTap();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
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
    return ACUIHoverBuilder(
      builder: (context, hovered) {
        return _buildTile(context, theme, hovered);
      },
    );
  }

  Widget _buildTile(BuildContext context, ACUIThemeData theme, bool hovered) {
    final selected = widget.selected;
    final color = selected
        ? ACUIReferenceColors.sidebarInk
        : (hovered ? theme.textColor : theme.bodyTextColor);
    final fill = selected
        ? ACUIColors.sidebarActive
        : (hovered ? ACUIColors.sidebarHover : ACUIReferenceColors.transparent);
    Widget tile = AnimatedContainer(
      duration: ACUIAnimations.fast,
      curve: ACUIAnimations.standard,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          if (widget.icon != null) ...[
            IconTheme(
              data: IconThemeData(
                color: selected
                    ? ACUIReferenceColors.sidebarInk
                    : theme.textMutedColor,
                size: 20,
              ),
              child: widget.icon!,
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              widget.label,
              style: ACUITextStyles.labelLarge.copyWith(
                fontSize: 14,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
    if (_focused) {
      tile = CustomPaint(
        foregroundPainter: _NavFocusRing(color: theme.primaryColor),
        child: tile,
      );
    }
    return MergeSemantics(
      child: Semantics(
        button: true,
        selected: selected,
        child: Focus(
          onFocusChange: (focused) => setState(() => _focused = focused),
          onKeyEvent: _handleKey,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _activate,
            child: tile,
          ),
        ),
      ),
    );
  }
}

class _NavFocusRing extends CustomPainter {
  const _NavFocusRing({required this.color});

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
  bool shouldRepaint(_NavFocusRing oldDelegate) => oldDelegate.color != color;
}
