import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../theme/acui_motion.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_painters.dart';
import '../common/acui_hover_builder.dart';

part 'parts/dropdown_menu.dart';
part 'parts/dropdown_trigger.dart';

/// Animal Island select dropdown.
///
/// Trigger: white surface, 2px `#E8DCC8` border, 12px corners, semibold brown
/// value and a caret that rotates when open. The menu is the butter-yellow
/// `#FFEEA0` panel with 28px corners, golden pill highlight on the selected row
/// and a sliding orange cursor triangle on hover.
class ACUIDropdown<T> extends StatefulWidget {
  const ACUIDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
    this.hint,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
    super.key,
  });

  final T? value;
  final List<ACUIDropdownItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final Widget? hint;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? iconColor;
  final EdgeInsets padding;

  @override
  State<ACUIDropdown<T>> createState() => _ACUIDropdownState<T>();
}

class _ACUIDropdownState<T> extends State<ACUIDropdown<T>> {
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  bool _isOpen = false;

  @override
  void dispose() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    super.dispose();
  }

  void _toggleDropdown() {
    if (_isOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _openDropdown() {
    final overlay = Overlay.of(context);
    final size = (context.findRenderObject()! as RenderBox).size;
    final colors = _DropdownColors.resolve(
      widget: widget,
      theme: ACUITheme.of(context),
      isOpen: true,
      hovered: false,
      enabled: true,
    );
    _overlayEntry = OverlayEntry(
      builder: (context) => _DropdownOverlay<T>(
        link: _layerLink,
        width: size.width < 140 ? 140 : size.width,
        items: widget.items,
        value: widget.value,
        colors: colors,
        onSelected: _selectItem,
        onDismiss: _closeDropdown,
      ),
    );
    overlay.insert(_overlayEntry!);
    setState(() => _isOpen = true);
  }

  void _closeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) setState(() => _isOpen = false);
  }

  void _selectItem(T? value) {
    _closeDropdown();
    widget.onChanged?.call(value);
  }

  Widget _buildTriggerContent(_DropdownColors colors) {
    final selectedItem = widget.items.cast<ACUIDropdownItem<T>?>().firstWhere(
      (item) => item?.value == widget.value,
      orElse: () => null,
    );
    if (widget.value != null && selectedItem != null) {
      return DefaultTextStyle(
        style: ACUITextStyles.bodyMedium.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: colors.text,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        child: selectedItem.child,
      );
    }
    if (widget.hint != null) {
      return DefaultTextStyle(
        style: ACUITextStyles.bodyMedium.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: colors.placeholder,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        child: widget.hint!,
      );
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onChanged != null;
    final theme = ACUITheme.of(context);
    return CompositedTransformTarget(
      link: _layerLink,
      child: ACUIHoverBuilder(
        enabled: enabled,
        builder: (context, hovered) {
          final colors = _DropdownColors.resolve(
            widget: widget,
            theme: theme,
            isOpen: _isOpen,
            hovered: hovered,
            enabled: enabled,
          );
          return _DropdownTrigger(
            colors: colors,
            isOpen: _isOpen,
            enabled: enabled,
            padding: widget.padding,
            onTap: enabled ? _toggleDropdown : null,
            child: _buildTriggerContent(colors),
          );
        },
      ),
    );
  }
}

class _DropdownOverlay<T> extends StatefulWidget {
  const _DropdownOverlay({
    required this.link,
    required this.width,
    required this.items,
    required this.value,
    required this.colors,
    required this.onSelected,
    required this.onDismiss,
  });

  final LayerLink link;
  final double width;
  final List<ACUIDropdownItem<T>> items;
  final T? value;
  final _DropdownColors colors;
  final ValueChanged<T?> onSelected;
  final VoidCallback onDismiss;

  @override
  State<_DropdownOverlay<T>> createState() => _DropdownOverlayState<T>();
}

class _DropdownOverlayState<T> extends State<_DropdownOverlay<T>> {
  final FocusNode _focusNode = FocusNode();
  late int _highlighted = _initialIndex();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  int _initialIndex() {
    final index = widget.items.indexWhere(
      (item) => item.value == widget.value,
    );
    if (index >= 0) return index;
    return widget.items.isEmpty ? -1 : 0;
  }

  void _move(int delta) {
    final count = widget.items.length;
    if (count == 0) return;
    setState(() {
      _highlighted = (_highlighted + delta + count) % count;
    });
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowDown) {
      _move(1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      _move(-1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.home) {
      if (widget.items.isNotEmpty) setState(() => _highlighted = 0);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.end) {
      if (widget.items.isNotEmpty) {
        setState(() => _highlighted = widget.items.length - 1);
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space) {
      if (_highlighted >= 0 && _highlighted < widget.items.length) {
        widget.onSelected(widget.items[_highlighted].value);
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape) {
      widget.onDismiss();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _focusNode,
      onKeyEvent: _handleKey,
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: widget.onDismiss,
              child: const SizedBox.expand(),
            ),
          ),
          Positioned(
            width: widget.width,
            child: CompositedTransformFollower(
              link: widget.link,
              showWhenUnlinked: false,
              targetAnchor: Alignment.bottomLeft,
              followerAnchor: Alignment.topLeft,
              offset: const Offset(0, 6),
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: 1),
                duration: const Duration(milliseconds: 200),
                curve: ACUIAnimations.standard,
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, -4 * (1 - value)),
                      child: child,
                    ),
                  );
                },
                child: _DropdownMenu<T>(
                  items: widget.items,
                  value: widget.value,
                  highlightedIndex: _highlighted,
                  textColor: widget.colors.text,
                  menuBackground: widget.colors.menuBackground,
                  onSelected: widget.onSelected,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A single option of [ACUIDropdown].
class ACUIDropdownItem<T> {
  const ACUIDropdownItem({required this.value, required this.child});

  final T? value;
  final Widget child;
}
