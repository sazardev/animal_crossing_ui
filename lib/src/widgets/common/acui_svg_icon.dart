import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/acui_app.dart';

/// Custom SVG icon widget for Animal Crossing UI internal components.
/// This provides consistent, themed icons for the ACUI package.
class ACUISvgIcon extends StatelessWidget {
  const ACUISvgIcon(this.iconName, {this.size = 24.0, this.color, super.key});

  final String iconName;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveColor = color ?? theme.textColor;

    return SvgPicture.asset(
      'packages/animal_crossing_ui/lib/src/assets/icons/$iconName.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(effectiveColor, BlendMode.srcIn),
    );
  }
}

/// Available ACUI SVG icons
class ACUISvgIcons {
  ACUISvgIcons._();

  static const String arrowLeft = 'arrow_left';
  static const String arrowRight = 'arrow_right';
  static const String arrowUp = 'arrow_up';
  static const String arrowDown = 'arrow_down';
  static const String chevronUp = 'chevron_up';
  static const String chevronDown = 'chevron_down';
  static const String chevronLeft = 'chevron_left';
  static const String chevronRight = 'chevron_right';
  static const String close = 'close';
  static const String check = 'check';
  static const String calendar = 'calendar';
  static const String clock = 'clock';
  static const String search = 'search';
  static const String filter = 'filter';
  static const String sort = 'sort';
}
