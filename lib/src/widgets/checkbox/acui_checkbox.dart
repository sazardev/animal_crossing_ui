import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_icon.dart';

/// A checkbox widget with Animal Crossing style - rounded and playful.
/// Does not use Material or Cupertino dependencies.
class ACUICheckbox extends StatelessWidget {
  const ACUICheckbox({
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.inactiveColor,
    this.checkColor,
    this.size = 24.0,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? checkColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveActiveColor = activeColor ?? theme.primaryColor;
    final effectiveInactiveColor = inactiveColor ?? theme.surfaceColor;
    final effectiveCheckColor = checkColor ?? theme.surfaceColor;

    return GestureDetector(
      onTap: onChanged != null ? () => onChanged!(!value) : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: value ? effectiveActiveColor : effectiveInactiveColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
        ),
        child: value
            ? Center(
                child: ACUIIcon(
                  const IconData(0xe5ca, fontFamily: 'MaterialIcons'),
                  size: size * 0.7,
                  color: effectiveCheckColor,
                ),
              )
            : null,
      ),
    );
  }
}
