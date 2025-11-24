import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_svg_icon.dart';

/// Clock time picker dialog, like setting your island time.
///
/// ## What it does
///
/// Shows modal time selection dialog with hour/minute spinners. Supports 12-hour
/// (with AM/PM) or 24-hour format. Up/down arrows to adjust values. Returns
/// TimeOfDay or null if cancelled. Fade+scale animation. Dark barrier, dismissible.
///
/// ## Contract
///
/// **showACUITimePicker()** function:
/// - **context**: BuildContext (required)
/// - **initialTime**: Initial time (required)
/// - **use24HourFormat**: Use 24-hour vs 12-hour (defaults to false = 12-hour)
/// - **Returns**: `Future<TimeOfDay?>` - selected time or null if cancelled
///
/// Visual specs:
/// - Hour and minute columns with up/down arrows
/// - 12-hour mode: AM/PM selector
/// - 24-hour mode: 0-23 hours
/// - Animation: 250ms fade + scale (easeOutBack)
/// - Barrier: 50% black, dismissible
///
/// ## Quick start
///
/// ```dart
/// // Basic time selection
/// final time = await showACUITimePicker(
///   context: context,
///   initialTime: TimeOfDay.now(),
/// );
///
/// if (time != null) {
///   print('Selected: ${time.hour}:${time.minute}');
/// }
///
/// // 24-hour format
/// final time24 = await showACUITimePicker(
///   context: context,
///   initialTime: TimeOfDay(hour: 14, minute: 30),
///   use24HourFormat: true,
/// );
/// ```
///
/// ## Developer tips
///
/// **TimeOfDay**: Flutter's time representation (hour 0-23, minute 0-59):
/// ```dart
/// final time = TimeOfDay(hour: 14, minute: 30);  // 2:30 PM
/// print('${time.hour}:${time.minute}');  // "14:30"
/// print(time.format(context));  // "2:30 PM" (locale-aware)
/// ```
///
/// **Null handling**: Returns null if cancelled:
/// ```dart
/// final time = await showACUITimePicker(...);
/// if (time == null) return;
/// // Use time safely
/// ```
///
/// **12 vs 24 hour**: Choose based on locale/user preference:
/// ```dart
/// final use24Hour = MediaQuery.of(context).alwaysUse24HourFormat;
/// final time = await showACUITimePicker(
///   context: context,
///   initialTime: TimeOfDay.now(),
///   use24HourFormat: use24Hour,
/// );
/// ```
///
/// ## Common patterns
///
/// **Meeting scheduler**:
/// ```dart
/// Future<TimeOfDay?> pickMeetingTime(BuildContext context) {
///   return showACUITimePicker(
///     context: context,
///     initialTime: TimeOfDay(hour: 9, minute: 0),
///   );
/// }
/// ```
///
/// **Alarm setter**:
/// ```dart
/// Future<TimeOfDay?> setAlarm(BuildContext context) {
///   return showACUITimePicker(
///     context: context,
///     initialTime: TimeOfDay(hour: 7, minute: 0),
///   );
/// }
/// ```
///
/// **DateTime combination**:
/// ```dart
/// Future<DateTime?> pickDateTime(BuildContext context) async {
///   final date = await showACUIDatePicker(
///     context: context,
///     initialDate: DateTime.now(),
///   );
///   if (date == null) return null;
///
///   final time = await showACUITimePicker(
///     context: context,
///     initialTime: TimeOfDay.now(),
///   );
///   if (time == null) return null;
///
///   return DateTime(
///     date.year,
///     date.month,
///     date.day,
///     time.hour,
///     time.minute,
///   );
/// }
/// ```
///
/// ## Platform notes
///
/// - Uses PopupRoute with Navigator
/// - Hour/minute spinners with arrows
/// - 12-hour: AM/PM toggle
/// - 24-hour: 0-23 range
/// - Fade + scale animation (250ms)
/// - Dark barrier (50%), dismissible
/// - No Material/Cupertino dependencies
///
/// See also: [showACUIDatePicker], [TimeOfDay], [ACUIDialog]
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
                        color: theme.primaryColor.withValues(alpha: 0.2),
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
              color: theme.primaryColor.withValues(alpha: 0.1),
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
            color: theme.primaryColor.withValues(alpha: 0.1),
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
              color: theme.primaryColor.withValues(alpha: 0.1),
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
