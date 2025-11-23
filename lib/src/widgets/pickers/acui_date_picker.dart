import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_svg_icon.dart';

/// Shows a date picker dialog with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
Future<DateTime?> showACUIDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
}) {
  return Navigator.of(context).push<DateTime>(
    _ACUIDatePickerRoute(
      initialDate: initialDate,
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime(2100),
    ),
  );
}

class _ACUIDatePickerRoute extends PopupRoute<DateTime> {
  _ACUIDatePickerRoute({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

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
    return ACUIDatePicker(
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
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

/// A date picker widget with Animal Crossing style.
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

  void _selectDate(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  void _confirm() {
    Navigator.of(context).pop(_selectedDate);
  }

  void _cancel() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final monthNames = [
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

    return Center(
      child: Container(
        width: 320,
        margin: const EdgeInsets.all(ACUISpacing.lg),
        padding: const EdgeInsets.all(ACUISpacing.lg),
        decoration: BoxDecoration(
          color: theme.surfaceColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.xl),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Month/Year header with navigation
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: _previousMonth,
                  child: Container(
                    padding: const EdgeInsets.all(ACUISpacing.xs),
                    decoration: BoxDecoration(
                      color: theme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
                    ),
                    child: ACUISvgIcon(
                      ACUISvgIcons.arrowLeft,
                      size: 20,
                      color: theme.primaryColor,
                    ),
                  ),
                ),
                Text(
                  '${monthNames[_currentMonth.month - 1]} ${_currentMonth.year}',
                  style: ACUITextStyles.titleMedium.copyWith(
                    color: theme.textColor,
                  ),
                ),
                GestureDetector(
                  onTap: _nextMonth,
                  child: Container(
                    padding: const EdgeInsets.all(ACUISpacing.xs),
                    decoration: BoxDecoration(
                      color: theme.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
                    ),
                    child: ACUISvgIcon(
                      ACUISvgIcons.arrowRight,
                      size: 20,
                      color: theme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: ACUISpacing.md),

            // Weekday headers
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
                  .map(
                    (day) => SizedBox(
                      width: 36,
                      child: Center(
                        child: Text(
                          day,
                          style: ACUITextStyles.labelSmall.copyWith(
                            color: theme.textSecondaryColor,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: ACUISpacing.sm),

            // Calendar grid
            _buildCalendarGrid(theme),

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

  Widget _buildCalendarGrid(ACUIThemeData theme) {
    final daysInMonth = DateTime(
      _currentMonth.year,
      _currentMonth.month + 1,
      0,
    ).day;
    final firstWeekday = DateTime(
      _currentMonth.year,
      _currentMonth.month,
      1,
    ).weekday;
    final offset = firstWeekday % 7;

    final days = <Widget>[];

    // Add empty cells for offset
    for (var i = 0; i < offset; i++) {
      days.add(const SizedBox(width: 36, height: 36));
    }

    // Add day cells
    for (var day = 1; day <= daysInMonth; day++) {
      final date = DateTime(_currentMonth.year, _currentMonth.month, day);
      final isSelected =
          _selectedDate.year == date.year &&
          _selectedDate.month == date.month &&
          _selectedDate.day == date.day;
      final isToday =
          DateTime.now().year == date.year &&
          DateTime.now().month == date.month &&
          DateTime.now().day == date.day;

      days.add(
        GestureDetector(
          onTap: () => _selectDate(date),
          child: Container(
            width: 36,
            height: 36,
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: isSelected
                  ? theme.primaryColor
                  : (isToday ? theme.primaryColor.withOpacity(0.2) : null),
              borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
            ),
            child: Center(
              child: Text(
                '$day',
                style: ACUITextStyles.bodyMedium.copyWith(
                  color: isSelected ? theme.surfaceColor : theme.textColor,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Wrap(children: days);
  }
}
