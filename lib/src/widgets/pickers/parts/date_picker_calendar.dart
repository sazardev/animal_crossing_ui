part of '../acui_date_picker.dart';

class _CalendarGrid extends StatelessWidget {
  const _CalendarGrid({
    required this.currentMonth,
    required this.selectedDate,
    required this.firstDate,
    required this.lastDate,
    required this.onSelectDate,
  });

  final DateTime currentMonth;
  final DateTime selectedDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime> onSelectDate;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final firstOfMonth = DateTime(currentMonth.year, currentMonth.month);
    final leading = firstOfMonth.weekday % 7;
    final gridStart = firstOfMonth.subtract(Duration(days: leading));
    final now = DateTime.now();

    final rows = <Widget>[];
    for (var week = 0; week < 6; week++) {
      rows.add(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var weekday = 0; weekday < 7; weekday++)
              Builder(
                builder: (context) {
                  final index = week * 7 + weekday;
                  final date = gridStart.add(Duration(days: index));
                  final disabled =
                      date.isBefore(
                        DateTime(
                          firstDate.year,
                          firstDate.month,
                          firstDate.day,
                        ),
                      ) ||
                      date.isAfter(
                        DateTime(lastDate.year, lastDate.month, lastDate.day),
                      );
                  return _CalendarDayCell(
                    date: date,
                    theme: theme,
                    isSelected: _sameDate(selectedDate, date),
                    isToday: _sameDate(now, date),
                    isOutside: date.month != currentMonth.month,
                    isDisabled: disabled,
                    onTap: disabled ? null : () => onSelectDate(date),
                  );
                },
              ),
          ],
        ),
      );
    }
    return Column(mainAxisSize: MainAxisSize.min, children: rows);
  }

  bool _sameDate(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _CalendarDayCell extends StatefulWidget {
  const _CalendarDayCell({
    required this.date,
    required this.theme,
    required this.isSelected,
    required this.isToday,
    required this.isOutside,
    required this.isDisabled,
    required this.onTap,
  });

  final DateTime date;
  final ACUIThemeData theme;
  final bool isSelected;
  final bool isToday;
  final bool isOutside;
  final bool isDisabled;
  final VoidCallback? onTap;

  @override
  State<_CalendarDayCell> createState() => _CalendarDayCellState();
}

class _CalendarDayCellState extends State<_CalendarDayCell> {
  bool _hovered = false;
  bool _focused = false;

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || widget.onTap == null) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      widget.onTap!.call();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    final selected = widget.isSelected;
    final hovered = _hovered && !widget.isDisabled;
    final Color textColor;
    if (widget.isDisabled) {
      textColor = ACUIColors.shadowInput;
    } else if (selected) {
      textColor = ACUIReferenceColors.white;
    } else if (hovered || widget.isToday) {
      textColor = theme.primaryColor;
    } else if (widget.isOutside) {
      textColor = theme.textDisabledColor;
    } else {
      textColor = theme.bodyTextColor;
    }

    final Color? background = selected
        ? theme.primaryColor
        : (hovered ? theme.primaryBackgroundColor : null);

    final visual = Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
        border: widget.isToday && !selected
            ? Border.all(color: theme.primaryColor, width: 1.5)
            : null,
      ),
      child: Text(
        '${widget.date.day}',
        style: ACUITextStyles.bodyMedium.copyWith(
          fontSize: 13,
          fontWeight: selected || widget.isToday
              ? FontWeight.w700
              : (widget.isOutside ? FontWeight.w400 : FontWeight.w500),
          color: textColor,
          height: 1,
        ),
      ),
    );

    return Semantics(
      button: true,
      selected: selected,
      enabled: !widget.isDisabled,
      label:
          '${widget.date.day} ${_monthShort(widget.date.month)} ${widget.date.year}',
      child: Focus(
        canRequestFocus: !widget.isDisabled,
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: _handleKey,
        child: MouseRegion(
          cursor: widget.isDisabled
              ? SystemMouseCursors.forbidden
              : SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: SizedBox(
              width: 40,
              height: 40,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  visual,
                  if (_focused && !widget.isDisabled)
                    IgnorePointer(
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: theme.focusColor, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _monthShort(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }
}
