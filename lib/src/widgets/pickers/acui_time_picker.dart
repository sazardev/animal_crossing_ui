import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_svg_icon.dart';

/// Shows a time picker dialog with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
Future<TimeOfDay?> showACUITimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
  bool use24HourFormat = false,
}) {
  return Navigator.of(context).push<TimeOfDay>(
    _ACUITimePickerRoute(
      initialTime: initialTime,
      use24HourFormat: use24HourFormat,
    ),
  );
}

class _ACUITimePickerRoute extends PopupRoute<TimeOfDay> {
  _ACUITimePickerRoute({
    required this.initialTime,
    required this.use24HourFormat,
  });

  final TimeOfDay initialTime;
  final bool use24HourFormat;

  @override
  Color? get barrierColor => const Color(0x80000000);

  @override
  bool get barrierDismissible => true;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Duration get transitionDuration => const Duration(milliseconds: 250);

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return ACUITimePicker(
      initialTime: initialTime,
      use24HourFormat: use24HourFormat,
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(
      opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
      child: ScaleTransition(
        scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
        child: child,
      ),
    );
  }
}

/// A time picker widget with Animal Crossing style.
class ACUITimePicker extends StatefulWidget {
  const ACUITimePicker({
    required this.initialTime,
    this.use24HourFormat = false,
    super.key,
  });

  final TimeOfDay initialTime;
  final bool use24HourFormat;

  @override
  State<ACUITimePicker> createState() => _ACUITimePickerState();
}

class _ACUITimePickerState extends State<ACUITimePicker> {
  late int _hour;
  late int _minute;
  late bool _isAM;

  @override
  void initState() {
    super.initState();
    _hour = widget.initialTime.hour;
    _minute = widget.initialTime.minute;
    _isAM = _hour < 12;

    if (!widget.use24HourFormat && _hour > 12) {
      _hour = _hour - 12;
    } else if (!widget.use24HourFormat && _hour == 0) {
      _hour = 12;
    }
  }

  void _incrementHour() {
    setState(() {
      if (widget.use24HourFormat) {
        _hour = (_hour + 1) % 24;
      } else {
        _hour = _hour % 12 + 1;
      }
    });
  }

  void _decrementHour() {
    setState(() {
      if (widget.use24HourFormat) {
        _hour = (_hour - 1 + 24) % 24;
      } else {
        _hour = (_hour - 2 + 12) % 12 + 1;
      }
    });
  }

  void _incrementMinute() {
    setState(() {
      _minute = (_minute + 1) % 60;
    });
  }

  void _decrementMinute() {
    setState(() {
      _minute = (_minute - 1 + 60) % 60;
    });
  }

  void _togglePeriod() {
    setState(() {
      _isAM = !_isAM;
    });
  }

  void _confirm() {
    int finalHour = _hour;
    if (!widget.use24HourFormat) {
      if (_isAM && _hour == 12) {
        finalHour = 0;
      } else if (!_isAM && _hour != 12) {
        finalHour = _hour + 12;
      }
    }
    Navigator.of(context).pop(TimeOfDay(hour: finalHour, minute: _minute));
  }

  void _cancel() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Center(
      child: Container(
        width: 280,
        margin: const EdgeInsets.all(ACUISpacing.lg),
        padding: const EdgeInsets.all(ACUISpacing.lg),
        decoration: BoxDecoration(
          color: theme.surfaceColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.xl),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select Time',
              style: ACUITextStyles.titleMedium.copyWith(
                color: theme.textColor,
              ),
            ),
            const SizedBox(height: ACUISpacing.lg),

            // Time display
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Hour picker
                _buildNumberPicker(
                  value: _hour,
                  onIncrement: _incrementHour,
                  onDecrement: _decrementHour,
                  theme: theme,
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ACUISpacing.sm,
                  ),
                  child: Text(
                    ':',
                    style: ACUITextStyles.displayMedium.copyWith(
                      color: theme.textColor,
                    ),
                  ),
                ),

                // Minute picker
                _buildNumberPicker(
                  value: _minute,
                  onIncrement: _incrementMinute,
                  onDecrement: _decrementMinute,
                  theme: theme,
                ),

                if (!widget.use24HourFormat) ...[
                  const SizedBox(width: ACUISpacing.md),
                  // AM/PM toggle
                  GestureDetector(
                    onTap: _togglePeriod,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ACUISpacing.sm,
                        vertical: ACUISpacing.md,
                      ),
                      decoration: BoxDecoration(
                        color: theme.primaryColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(
                          ACUIBorderRadius.md,
                        ),
                      ),
                      child: Text(
                        _isAM ? 'AM' : 'PM',
                        style: ACUITextStyles.titleMedium.copyWith(
                          color: theme.textColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),

            const SizedBox(height: ACUISpacing.lg),

            // Action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: _cancel,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: ACUISpacing.md,
                      vertical: ACUISpacing.sm,
                    ),
                    child: Text(
                      'Cancel',
                      style: ACUITextStyles.bodyMedium.copyWith(
                        color: theme.textSecondaryColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: ACUISpacing.sm),
                GestureDetector(
                  onTap: _confirm,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: ACUISpacing.md,
                      vertical: ACUISpacing.sm,
                    ),
                    decoration: BoxDecoration(
                      color: theme.primaryColor,
                      borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                    ),
                    child: Text(
                      'OK',
                      style: ACUITextStyles.bodyMedium.copyWith(
                        color: theme.surfaceColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNumberPicker({
    required int value,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
    required ACUIThemeData theme,
  }) {
    return Column(
      children: [
        // Increment button
        GestureDetector(
          onTap: onIncrement,
          child: Container(
            padding: const EdgeInsets.all(ACUISpacing.xs),
            decoration: BoxDecoration(
              color: theme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
            ),
            child: ACUISvgIcon(
              ACUISvgIcons.arrowUp,
              size: 16,
              color: theme.primaryColor,
            ),
          ),
        ),

        // Value display
        Container(
          width: 60,
          padding: const EdgeInsets.symmetric(vertical: ACUISpacing.sm),
          decoration: BoxDecoration(
            color: theme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
          ),
          child: Center(
            child: Text(
              value.toString().padLeft(2, '0'),
              style: ACUITextStyles.displaySmall.copyWith(
                color: theme.textColor,
              ),
            ),
          ),
        ),

        // Decrement button
        GestureDetector(
          onTap: onDecrement,
          child: Container(
            padding: const EdgeInsets.all(ACUISpacing.xs),
            decoration: BoxDecoration(
              color: theme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
            ),
            child: ACUISvgIcon(
              ACUISvgIcons.arrowDown,
              size: 16,
              color: theme.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}

/// Time of day representation
class TimeOfDay {
  const TimeOfDay({required this.hour, required this.minute});

  final int hour;
  final int minute;

  String format12Hour() {
    final h = hour % 12 == 0 ? 12 : hour % 12;
    final m = minute.toString().padLeft(2, '0');
    final period = hour < 12 ? 'AM' : 'PM';
    return '$h:$m $period';
  }

  String format24Hour() {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  String toString() => format24Hour();
}
