import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_svg_icon.dart';

/// A dropdown menu like selecting your favorite villagers.
///
/// ACUIDropdown displays a button that opens an overlay menu when tapped.
/// Perfect for selection lists where space is limited. Shows the selected
/// value or a hint when nothing is selected.
///
/// ## What it does
///
/// Displays a rounded button showing the current selection. Tapping opens
/// an overlay menu with all options. Selecting an option closes the menu
/// and calls onChanged. Tapping outside the menu closes it.
///
/// ## Contract
///
/// **Required:**
/// - `value`: Currently selected value (type `T?`, null if nothing selected)
/// - `items`: List of `ACUIDropdownItem<T>` options
/// - `onChanged`: Callback with selected value when changed
///
/// **Optional:**
/// - `hint`: Widget shown when value is null (usually Text)
/// - `backgroundColor`: Button background (default: theme surface)
/// - `textColor`: Text color (default: theme text color)
/// - `iconColor`: Dropdown arrow color (default: theme text color)
/// - `padding`: Button internal padding (default: 16px horizontal, 8px vertical)
///
/// **Behavior:**
/// - Tapping button toggles menu overlay
/// - Menu appears below button
/// - Tapping outside closes menu
/// - Selecting item closes menu and calls onChanged
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic dropdown
/// String? _fruit;
/// ACUIDropdown<String>(
///   value: _fruit,
///   hint: Text('Select a fruit'),
///   items: [
///     ACUIDropdownItem(value: 'apple', child: Text('Apple')),
///     ACUIDropdownItem(value: 'orange', child: Text('Orange')),
///     ACUIDropdownItem(value: 'pear', child: Text('Pear')),
///   ],
///   onChanged: (val) => setState(() => _fruit = val),
/// )
///
/// // With enum
/// enum ShirtSize { small, medium, large }
/// ShirtSize? _size;
/// ACUIDropdown<ShirtSize>(
///   value: _size,
///   hint: Text('Select size'),
///   items: ShirtSize.values.map((size) {
///     return ACUIDropdownItem(
///       value: size,
///       child: Text(size.name.toUpperCase()),
///     );
///   }).toList(),
///   onChanged: (val) => setState(() => _size = val),
/// )
///
/// // Custom colors
/// ACUIDropdown<int>(
///   value: _rating,
///   items: [1, 2, 3, 4, 5].map((r) {
///     return ACUIDropdownItem(value: r, child: Text('$r stars'));
///   }).toList(),
///   onChanged: (val) => setState(() => _rating = val),
///   backgroundColor: ACUIColors.leafGreen.withValues(alpha: 0.1),
///   textColor: ACUIColors.leafGreen,
/// )
/// ```
///
/// ## Developer tips
///
/// **Form integration:** Combine with labels and validation:
/// ```dart
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   children: [
///     Text('Country', style: ACUITextStyles.labelLarge),
///     SizedBox(height: 8),
///     ACUIDropdown<String>(
///       value: _country,
///       hint: Text('Select country'),
///       items: countries.map((c) => ACUIDropdownItem(value: c.code, child: Text(c.name))).toList(),
///       onChanged: (val) => setState(() => _country = val),
///     ),
///     if (_country == null && _submitted)
///       Padding(
///         padding: EdgeInsets.only(top: 4),
///         child: Text('Required', style: TextStyle(color: ACUIColors.accentRed, fontSize: 12)),
///       ),
///   ],
/// )
/// ```
///
/// **Dynamic items:** Rebuild dropdown when items change:
/// ```dart
/// ACUIDropdown<String>(
///   value: _city,
///   hint: Text('Select city'),
///   items: _getCitiesForCountry(_selectedCountry).map((city) {
///     return ACUIDropdownItem(value: city.id, child: Text(city.name));
///   }).toList(),
///   onChanged: (val) => setState(() => _city = val),
/// )
/// ```
///
/// **Custom item rendering:** Make items look fancy:
/// ```dart
/// ACUIDropdown<User>(
///   value: _selectedUser,
///   hint: Text('Assign to...'),
///   items: users.map((user) {
///     return ACUIDropdownItem(
///       value: user,
///       child: Row(
///         children: [
///           ACUIAvatar(imageUrl: user.avatarUrl, size: 24),
///           SizedBox(width: 8),
///           Text(user.name),
///         ],
///       ),
///     );
///   }).toList(),
///   onChanged: (val) => setState(() => _selectedUser = val),
/// )
/// ```
///
/// **Null safety:** Value can be null (nothing selected):
/// ```dart
/// String? _option; // Nullable type
/// ACUIDropdown<String>(
///   value: _option, // Can be null
///   hint: Text('Choose option'), // Shown when _option is null
///   items: [...],
///   onChanged: (val) => setState(() => _option = val),
/// )
/// ```
///
/// **Performance:** Overlay is created on-demand. Safe to use in scrollable lists.
///
/// ## Common patterns
///
/// **Settings dropdown:**
/// ```dart
/// ACUICard(
///   child: Padding(
///     padding: EdgeInsets.all(16),
///     child: Row(
///       mainAxisAlignment: MainAxisAlignment.spaceBetween,
///       children: [
///         Column(
///           crossAxisAlignment: CrossAxisAlignment.start,
///           children: [
///             Text('Language', style: ACUITextStyles.bodyLarge),
///             Text('App display language', style: ACUITextStyles.bodySmall),
///           ],
///         ),
///         SizedBox(width: 16),
///         SizedBox(
///           width: 150,
///           child: ACUIDropdown<String>(
///             value: _language,
///             items: languages.map((l) => ACUIDropdownItem(value: l.code, child: Text(l.name))).toList(),
///             onChanged: (val) => _changeLanguage(val),
///           ),
///         ),
///       ],
///     ),
///   ),
/// )
/// ```
///
/// **Filter dropdown:**
/// ```dart
/// Row(
///   children: [
///     Text('Sort by:'),
///     SizedBox(width: 8),
///     ACUIDropdown<SortOption>(
///       value: _sortBy,
///       items: [
///         ACUIDropdownItem(value: SortOption.name, child: Text('Name')),
///         ACUIDropdownItem(value: SortOption.date, child: Text('Date')),
///         ACUIDropdownItem(value: SortOption.price, child: Text('Price')),
///       ],
///       onChanged: (val) {
///         setState(() => _sortBy = val);
///         _reloadData();
///       },
///     ),
///   ],
/// )
/// ```
///
/// **Form with multiple dropdowns:**
/// ```dart
/// Column(
///   children: [
///     ACUIDropdown<String>(
///       value: _category,
///       hint: Text('Category'),
///       items: categories.map((c) => ACUIDropdownItem(value: c, child: Text(c))).toList(),
///       onChanged: (val) => setState(() => _category = val),
///     ),
///     SizedBox(height: 16),
///     if (_category != null)
///       ACUIDropdown<String>(
///         value: _subcategory,
///         hint: Text('Subcategory'),
///         items: _getSubcategories(_category!).map((s) => ACUIDropdownItem(value: s, child: Text(s))).toList(),
///         onChanged: (val) => setState(() => _subcategory = val),
///       ),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUICard`: Group dropdowns in form sections
/// - `ACUITextField`: Combine for complete forms
/// - `ACUIScaffold`: Build form screens
/// - `ACUIButton`: Submit forms with selected values
///
/// ## Platform notes
///
/// - **All platforms:** Overlay menu works consistently
/// - **Mobile:** Consider larger padding for easier tapping
/// - **Desktop/Web:** Menu appears below button, scrolls if too long
/// - **Overlay:** Menu dismissed by tapping outside or selecting item
///
/// See also: ACUIRadio for visible options, ACUITextField for text input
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
                      ? theme.primaryColor.withValues(alpha: 0.1)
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
