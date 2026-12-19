import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../core/acui_modal_route.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_shadows.dart';
import '../common/acui_svg_icon.dart';
import '../dialogs/acui_modal_parts.dart';

part 'parts/time_picker_controls.dart';

/// Opens an Animal Crossing style time picker modal.
Future<TimeOfDay?> showACUITimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
  bool use24HourFormat = false,
}) {
  return showACUIModal<TimeOfDay>(
    context: context,
    barrierLabel: 'Dismiss',
    builder: (context) => ACUITimePicker(
      initialTime: initialTime,
      use24HourFormat: use24HourFormat,
    ),
  );
}

/// Cream parchment time picker with stepper columns and an AM/PM pill.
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
      _hour -= 12;
    } else if (!widget.use24HourFormat && _hour == 0) {
      _hour = 12;
    }
  }

  void _incrementHour() {
    setState(() {
      _hour = widget.use24HourFormat ? (_hour + 1) % 24 : _hour % 12 + 1;
    });
  }

  void _decrementHour() {
    setState(() {
      _hour = widget.use24HourFormat
          ? (_hour - 1 + 24) % 24
          : (_hour - 2 + 12) % 12 + 1;
    });
  }

  void _incrementMinute() => setState(() => _minute = (_minute + 1) % 60);

  void _decrementMinute() => setState(() => _minute = (_minute - 1 + 60) % 60);

  void _togglePeriod() => setState(() => _isAM = !_isAM);

  void _confirm() {
    var finalHour = _hour;
    if (!widget.use24HourFormat) {
      if (_isAM && _hour == 12) {
        finalHour = 0;
      } else if (!_isAM && _hour != 12) {
        finalHour = _hour + 12;
      }
    }
    Navigator.of(context).pop(TimeOfDay(hour: finalHour, minute: _minute));
  }

  void _cancel() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Center(
      child: Semantics(
        container: true,
        label: 'Time picker',
        child: Container(
          width: 320,
          margin: const EdgeInsets.all(ACUISpacing.lg),
          padding: const EdgeInsets.fromLTRB(14, 18, 14, 16),
          decoration: BoxDecoration(
            color: theme.inputColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: theme.borderLightColor, width: 1.5),
            boxShadow: ACUIShadows.notification,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                header: true,
                child: Text(
                  'Select Time',
                  style: ACUITextStyles.titleMedium.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: theme.bodyTextColor,
                  ),
                ),
              ),
              const SizedBox(height: ACUISpacing.lg),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _NumberPickerColumn(
                      value: _hour,
                      label: 'Hour',
                      onIncrement: _incrementHour,
                      onDecrement: _decrementHour,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ACUISpacing.sm,
                      ),
                      child: ExcludeSemantics(
                        child: Text(
                          ':',
                          style: ACUITextStyles.displayMedium.copyWith(
                            fontWeight: FontWeight.w900,
                            color: theme.bodyTextColor,
                          ),
                        ),
                      ),
                    ),
                    _NumberPickerColumn(
                      value: _minute,
                      label: 'Minute',
                      onIncrement: _incrementMinute,
                      onDecrement: _decrementMinute,
                    ),
                    if (!widget.use24HourFormat) ...[
                      const SizedBox(width: ACUISpacing.md),
                      _PeriodToggle(isAm: _isAM, onTap: _togglePeriod),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: ACUISpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ACUIModalButton(label: 'Cancel', onPressed: _cancel),
                  const SizedBox(width: 12),
                  ACUIModalButton(
                    label: 'OK',
                    primary: true,
                    onPressed: _confirm,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Value object returned by [ACUITimePicker] / [showACUITimePicker].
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
