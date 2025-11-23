import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_svg_icon.dart';

/// A dropdown widget with Animal Crossing style - flat and rounded.
/// Does not use Material or Cupertino dependencies.
class ACUIDropdown<T> extends StatefulWidget {
  const ACUIDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
    this.hint,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
    this.padding = const EdgeInsets.symmetric(
      horizontal: ACUISpacing.md,
      vertical: ACUISpacing.sm,
    ),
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
    // Remove overlay without calling setState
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
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _closeDropdown,
        child: Stack(
          children: [
            Positioned(
              width: size.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0.0, size.height + 4.0),
                child: _buildDropdownMenu(),
              ),
            ),
          ],
        ),
      ),
    );

    overlay.insert(_overlayEntry!);
    setState(() => _isOpen = true);
  }

  void _closeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) {
      setState(() => _isOpen = false);
    }
  }

  void _selectItem(T? value) {
    _closeDropdown();
    widget.onChanged?.call(value);
  }

  Widget _buildDropdownMenu() {
    final theme = ACUITheme.of(context);
    final backgroundColor = widget.backgroundColor ?? theme.surfaceColor;

    return Container(
      margin: const EdgeInsets.only(top: ACUISpacing.xxs),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: widget.items.map((item) {
            final isSelected = item.value == widget.value;
            return GestureDetector(
              onTap: () => _selectItem(item.value),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: ACUISpacing.md,
                  vertical: ACUISpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? theme.primaryColor.withOpacity(0.1)
                      : const Color(0x00000000),
                ),
                child: DefaultTextStyle(
                  style: ACUITextStyles.bodyMedium.copyWith(
                    color: isSelected ? theme.primaryColor : theme.textColor,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                  child: item.child,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final backgroundColor = widget.backgroundColor ?? theme.surfaceColor;
    final textColor = widget.textColor ?? theme.textColor;
    final iconColor = widget.iconColor ?? theme.textSecondaryColor;

    final selectedItem = widget.items.firstWhere(
      (item) => item.value == widget.value,
      orElse: () => ACUIDropdownItem<T>(value: null, child: const SizedBox()),
    );

    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: widget.onChanged != null ? _toggleDropdown : null,
        child: Container(
          padding: widget.padding,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: widget.value != null
                    ? DefaultTextStyle(
                        style: ACUITextStyles.bodyMedium.copyWith(
                          color: textColor,
                        ),
                        child: selectedItem.child,
                      )
                    : widget.hint != null
                    ? DefaultTextStyle(
                        style: ACUITextStyles.bodyMedium.copyWith(
                          color: theme.textSecondaryColor,
                        ),
                        child: widget.hint!,
                      )
                    : const SizedBox(),
              ),
              const SizedBox(width: ACUISpacing.sm),
              ACUISvgIcon(
                _isOpen ? ACUISvgIcons.arrowUp : ACUISvgIcons.arrowDown,
                size: 16.0,
                color: iconColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A dropdown item for ACUIDropdown
class ACUIDropdownItem<T> {
  const ACUIDropdownItem({required this.value, required this.child});

  final T? value;
  final Widget child;
}
