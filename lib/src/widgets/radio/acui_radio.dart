import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A radio button widget with Animal Crossing style - circular and flat.
/// Does not use Material or Cupertino dependencies.
class ACUIRadio<T> extends StatelessWidget {
  const ACUIRadio({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.activeColor,
    this.inactiveColor,
    this.fillColor,
    this.size = 24.0,
    super.key,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? fillColor;
  final double size;

  bool get _isSelected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveActiveColor = activeColor ?? theme.primaryColor;
    final effectiveInactiveColor = inactiveColor ?? theme.surfaceColor;
    final effectiveFillColor = fillColor ?? theme.surfaceColor;

    return GestureDetector(
      onTap: onChanged != null ? () => onChanged!(value) : null,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _isSelected ? effectiveActiveColor : effectiveInactiveColor,
        ),
        child: _isSelected
            ? Center(
                child: Container(
                  width: size * 0.5,
                  height: size * 0.5,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: effectiveFillColor,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}

/// A radio button with label widget for easier form creation
class ACUIRadioListTile<T> extends StatelessWidget {
  const ACUIRadioListTile({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.title,
    this.subtitle,
    this.activeColor,
    this.inactiveColor,
    this.fillColor,
    this.radioSize = 24.0,
    this.padding = const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
    super.key,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final Widget title;
  final Widget? subtitle;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? fillColor;
  final double radioSize;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return GestureDetector(
      onTap: onChanged != null ? () => onChanged!(value) : null,
      child: Container(
        padding: padding,
        child: Row(
          children: [
            ACUIRadio<T>(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
              activeColor: activeColor,
              inactiveColor: inactiveColor,
              fillColor: fillColor,
              size: radioSize,
            ),
            const SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultTextStyle(
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                      color: theme.textColor,
                    ),
                    child: title,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4.0),
                    DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w400,
                        color: theme.textColor.withOpacity(0.7),
                      ),
                      child: subtitle!,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
