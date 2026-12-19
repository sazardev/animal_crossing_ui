import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../core/acui_modal_route.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_shadows.dart';
import '../common/acui_svg_icon.dart';
import '../dialogs/acui_modal_parts.dart';

part 'parts/date_picker_calendar.dart';
part 'parts/date_picker_header.dart';

/// Opens an Animal Crossing style date picker modal.
Future<DateTime?> showACUIDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
}) {
  return showACUIModal<DateTime>(
    context: context,
    barrierLabel: 'Dismiss',
    builder: (context) => ACUIDatePicker(
      initialDate: initialDate,
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
    ),
  );
}

/// Cream parchment date picker dialog with circular day selection.
class ACUIDatePicker extends StatefulWidget {
  const ACUIDatePicker({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
    super.key,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  State<ACUIDatePicker> createState() => _ACUIDatePickerState();
}

class _ACUIDatePickerState extends State<ACUIDatePicker> {
  late DateTime _currentMonth;
  late DateTime _selectedDate;

  static const _monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _currentMonth = DateTime(_selectedDate.year, _selectedDate.month);
  }

  void _previousMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
    });
  }

  void _selectDate(DateTime date) => setState(() {
    _selectedDate = date;
    _currentMonth = DateTime(date.year, date.month);
  });

  void _confirm() => Navigator.of(context).pop(_selectedDate);

  void _cancel() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Center(
      child: Semantics(
        container: true,
        label: 'Date picker',
        child: Container(
          width: 320,
          margin: const EdgeInsets.all(ACUISpacing.lg),
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
          decoration: BoxDecoration(
            color: theme.inputColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: theme.borderLightColor, width: 1.5),
            boxShadow: ACUIShadows.notification,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _MonthNavigator(
                label:
                    '${_monthNames[_currentMonth.month - 1]} ${_currentMonth.year}',
                onPrevious: _previousMonth,
                onNext: _nextMonth,
              ),
              const SizedBox(height: 10),
              const _WeekdayRow(),
              const SizedBox(height: 4),
              _CalendarGrid(
                currentMonth: _currentMonth,
                selectedDate: _selectedDate,
                firstDate: widget.firstDate,
                lastDate: widget.lastDate,
                onSelectDate: _selectDate,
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
