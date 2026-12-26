import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';

/// An Animal Island bottom navigation bar with pill-shaped selected items.
class ACUIBottomNavigationBar extends StatelessWidget {
  const ACUIBottomNavigationBar({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
    this.height = 68,
    super.key,
  });

  final List<ACUIBottomNavigationBarItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? unselectedColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.backgroundColor;
    final effectiveSelectedColor = selectedColor ?? theme.primaryColor;
    final effectiveUnselectedColor =
        unselectedColor ?? theme.textSecondaryColor;

    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        border: Border(
          top: BorderSide(color: theme.borderLightColor, width: 2),
        ),
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: _BottomNavItem(
                item: items[i],
                selected: i == currentIndex,
                selectedColor: effectiveSelectedColor,
                unselectedColor: effectiveUnselectedColor,
                onTap: () => onTap(i),
              ),
            ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatefulWidget {
  const _BottomNavItem({
    required this.item,
    required this.selected,
    required this.selectedColor,
    required this.unselectedColor,
    required this.onTap,
  });

  final ACUIBottomNavigationBarItem item;
  final bool selected;
  final Color selectedColor;
  final Color unselectedColor;
  final VoidCallback onTap;

  @override
  State<_BottomNavItem> createState() => _BottomNavItemState();
}

class _BottomNavItemState extends State<_BottomNavItem> {
  bool _hovered = false;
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
    final color = widget.selected
        ? ACUIReferenceColors.tabActiveText
        : (_hovered ? theme.textColor : widget.unselectedColor);

    Widget pill = AnimatedContainer(
      duration: ACUIAnimations.normal,
      curve: ACUIAnimations.standard,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: widget.selected
            ? widget.selectedColor
            : (_hovered
                  ? theme.primaryColor.withValues(alpha: 0.10)
                  : ACUIReferenceColors.transparent),
        borderRadius: BorderRadius.circular(999),
      ),
      child: DefaultTextStyle(
        style: ACUITextStyles.labelSmall.copyWith(
          fontSize: 11,
          fontWeight: widget.selected ? FontWeight.w700 : FontWeight.w600,
          color: color,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.item.icon != null)
              ExcludeSemantics(
                child: IconTheme(
                  data: IconThemeData(color: color, size: 22),
                  child: widget.item.icon!,
                ),
              ),
            if (widget.item.label != null) ...[
              if (widget.item.icon != null) const SizedBox(height: 2),
              Text(
                widget.item.label!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: ACUITextStyles.labelSmall.copyWith(
                  fontSize: 11,
                  fontWeight: widget.selected
                      ? FontWeight.w700
                      : FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ],
        ),
      ),
    );

    if (_focused) {
      pill = CustomPaint(
        foregroundPainter: _BottomNavFocusRing(color: theme.primaryColor),
        child: pill,
      );
    }

    return Semantics(
      button: true,
      selected: widget.selected,
      child: Focus(
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: _handleKey,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) {
            setState(() => _hovered = true);
            ACUISounds.hover(context);
          },
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _activate,
            child: Center(child: pill),
          ),
        ),
      ),
    );
  }
}

class _BottomNavFocusRing extends CustomPainter {
  const _BottomNavFocusRing({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-2, -2, size.width + 4, size.height + 4),
      const Radius.circular(999),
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
  bool shouldRepaint(_BottomNavFocusRing oldDelegate) =>
      oldDelegate.color != color;
}

/// Item model for [ACUIBottomNavigationBar].
@immutable
class ACUIBottomNavigationBarItem {
  const ACUIBottomNavigationBarItem({this.icon, this.label})
    : assert(icon != null || label != null, 'Provide an icon or a label');

  final Widget? icon;
  final String? label;
}

/// Minimal icon theme inherited widget used by the package (kept for API
/// compatibility; the Material-free equivalent of Flutter's IconTheme).
class IconTheme extends InheritedWidget {
  const IconTheme({required this.data, required super.child, super.key});

  final IconThemeData data;

  static IconThemeData of(BuildContext context) {
    final iconTheme = context.dependOnInheritedWidgetOfExactType<IconTheme>();
    return iconTheme?.data ?? const IconThemeData();
  }

  @override
  bool updateShouldNotify(IconTheme oldWidget) {
    return data != oldWidget.data;
  }
}

@immutable
class IconThemeData {
  const IconThemeData({this.color, this.size});

  final Color? color;
  final double? size;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is IconThemeData && other.color == color && other.size == size;
  }

  @override
  int get hashCode => Object.hash(color, size);
}
