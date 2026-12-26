import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_shadows.dart';

/// An Animal Island tab bar: rounded parchment container with a light header
/// strip and compact pill tabs. The active tab is a teal pill (`#0CC0B5`)
/// with cream text and a filled dot; inactive tabs show an outlined dot.
class ACUITabBar extends StatefulWidget {
  const ACUITabBar({
    required this.tabs,
    required this.currentIndex,
    required this.onTabSelected,
    this.icons,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
    this.showContainer = true,
    this.activeShadow = true,
    super.key,
  });

  final List<String> tabs;
  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final List<Widget?>? icons;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? unselectedColor;
  final bool showContainer;
  final bool activeShadow;

  @override
  State<ACUITabBar> createState() => _ACUITabBarState();
}

class _ACUITabBarState extends State<ACUITabBar> {
  int? _hoveredIndex;
  int? _focusedIndex;
  final List<FocusNode> _focusNodes = [];

  @override
  void initState() {
    super.initState();
    _syncFocusNodes(widget.tabs.length);
  }

  @override
  void didUpdateWidget(ACUITabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tabs.length != widget.tabs.length) {
      _syncFocusNodes(widget.tabs.length);
    }
  }

  @override
  void dispose() {
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _syncFocusNodes(int count) {
    while (_focusNodes.length < count) {
      _focusNodes.add(FocusNode());
    }
    while (_focusNodes.length > count) {
      _focusNodes.removeLast().dispose();
    }
  }

  void _select(int index) {
    if (index < 0 || index >= widget.tabs.length) return;
    if (index != widget.currentIndex) {
      ACUISounds.play(context, ACUISound.select);
    }
    widget.onTabSelected(index);
  }

  KeyEventResult _handleKey(int index, KeyEvent event) {
    if (event is! KeyDownEvent || widget.tabs.isEmpty) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    int? next;
    if (key == LogicalKeyboardKey.arrowRight) {
      next = (index + 1) % widget.tabs.length;
    } else if (key == LogicalKeyboardKey.arrowLeft) {
      next = (index - 1 + widget.tabs.length) % widget.tabs.length;
    } else if (key == LogicalKeyboardKey.home) {
      next = 0;
    } else if (key == LogicalKeyboardKey.end) {
      next = widget.tabs.length - 1;
    } else if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.space) {
      _select(index);
      return KeyEventResult.handled;
    }
    if (next == null) return KeyEventResult.ignored;
    _select(next);
    _focusNodes[next].requestFocus();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final selected =
        widget.selectedColor ??
        (theme.primaryColor == ACUIColors.primary
            ? ACUIReferenceColors.tabActive
            : theme.primaryColor);
    final unselected = widget.unselectedColor ?? theme.textColor;
    final headerTint = theme.isDark
        ? ACUIReferenceColors.white.withValues(alpha: 0.06)
        : ACUIReferenceColors.white.withValues(alpha: 0.60);
    final headerColor = Color.alphaBlend(headerTint, theme.backgroundColor);

    final row = Wrap(
      spacing: 4,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (var i = 0; i < widget.tabs.length; i++)
          _TabItem(
            label: widget.tabs[i],
            icon: widget.icons != null && i < widget.icons!.length
                ? widget.icons![i]
                : null,
            selected: i == widget.currentIndex,
            focused: _focusedIndex == i,
            hovered: _hoveredIndex == i,
            selectedColor: selected,
            unselectedColor: unselected,
            activeShadow: widget.activeShadow,
            focusNode: _focusNodes[i],
            onFocusChange: (focused) =>
                setState(() => _focusedIndex = focused ? i : null),
            onKeyEvent: (node, event) => _handleKey(i, event),
            onHover: (hovered) {
              if (hovered) ACUISounds.hover(context);
              setState(() => _hoveredIndex = hovered ? i : null);
            },
            onTap: () => _select(i),
          ),
      ],
    );

    if (!widget.showContainer) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: row,
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? headerColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.referenceLg),
        border: Border.all(color: theme.borderLightColor, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [Flexible(child: row)],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.focused,
    required this.hovered,
    required this.selectedColor,
    required this.unselectedColor,
    required this.activeShadow,
    required this.focusNode,
    required this.onFocusChange,
    required this.onKeyEvent,
    required this.onHover,
    required this.onTap,
  });

  final String label;
  final Widget? icon;
  final bool selected;
  final bool focused;
  final bool hovered;
  final Color selectedColor;
  final Color unselectedColor;
  final bool activeShadow;
  final FocusNode focusNode;
  final ValueChanged<bool> onFocusChange;
  final KeyEventResult Function(FocusNode, KeyEvent) onKeyEvent;
  final ValueChanged<bool> onHover;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final background = selected
        ? selectedColor
        : hovered
        ? theme.primaryColor.withValues(alpha: 0.10)
        : ACUIReferenceColors.transparent;
    final foreground = selected
        ? ACUIReferenceColors.tabActiveText
        : unselectedColor;

    Widget tab = AnimatedContainer(
      duration: ACUIAnimations.normal,
      curve: ACUIAnimations.standard,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.referenceLg),
        boxShadow: selected && activeShadow ? ACUIShadows.tabActive : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          _TabDot(selected: selected, color: foreground),
          if (icon != null) ...[
            const SizedBox(width: 8),
            AnimatedScale(
              duration: ACUIAnimations.normal,
              curve: ACUIAnimations.standard,
              scale: selected ? 1.2 : 1,
              child: icon,
            ),
          ],
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: ACUITextStyles.labelLarge.copyWith(
                fontSize: 14,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: foreground,
              ),
            ),
          ),
        ],
      ),
    );

    if (focused) {
      tab = CustomPaint(
        foregroundPainter: _TabFocusRing(
          color: theme.primaryColor,
          radius: ACUIBorderRadius.referenceLg,
        ),
        child: tab,
      );
    }

    return Semantics(
      button: true,
      selected: selected,
      child: Focus(
        focusNode: focusNode,
        onFocusChange: onFocusChange,
        onKeyEvent: onKeyEvent,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => onHover(true),
          onExit: (_) => onHover(false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: tab,
          ),
        ),
      ),
    );
  }
}

class _TabDot extends StatelessWidget {
  const _TabDot({required this.selected, required this.color});

  final bool selected;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? color : ACUIReferenceColors.transparent,
        border: selected ? null : Border.all(color: color, width: 1.5),
      ),
    );
  }
}

class _TabFocusRing extends CustomPainter {
  const _TabFocusRing({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-3, -3, size.width + 6, size.height + 6),
      Radius.circular(radius + 3),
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
  bool shouldRepaint(_TabFocusRing oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
