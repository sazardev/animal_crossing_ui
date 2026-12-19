part of '../acui_table.dart';

Alignment _tableAlignment(ACUITableColumnAlignment alignment) {
  return switch (alignment) {
    ACUITableColumnAlignment.start => Alignment.centerLeft,
    ACUITableColumnAlignment.center => Alignment.center,
    ACUITableColumnAlignment.end => Alignment.centerRight,
  };
}

class _TableCell<T> extends StatelessWidget {
  const _TableCell({
    required this.row,
    required this.column,
    required this.rowBuilder,
    required this.padding,
    required this.theme,
  });

  final T row;
  final ACUITableColumn<T> column;
  final String Function(T row, ACUITableColumn<T> column) rowBuilder;
  final EdgeInsets padding;
  final ACUIThemeData theme;

  @override
  Widget build(BuildContext context) {
    final Widget content;
    if (column.cellBuilder != null) {
      content = column.cellBuilder!(row);
    } else {
      content = Text(
        rowBuilder(row, column),
        style: ACUITextStyles.bodyMedium.copyWith(
          color: theme.bodyTextColor,
          height: 1.6,
        ),
        overflow: TextOverflow.ellipsis,
      );
    }
    final cell = Container(
      padding: padding,
      alignment: _tableAlignment(column.alignment),
      child: ClipRect(child: content),
    );
    if (column.width != null) return SizedBox(width: column.width, child: cell);
    return Expanded(flex: column.flex, child: cell);
  }
}

class _TableHeaderCell<T> extends StatefulWidget {
  const _TableHeaderCell({
    required this.column,
    required this.padding,
    required this.theme,
    required this.sortColumnKey,
    required this.sortDirection,
    required this.onSort,
  });

  final ACUITableColumn<T> column;
  final EdgeInsets padding;
  final ACUIThemeData theme;
  final String? sortColumnKey;
  final ACUITableSortDirection? sortDirection;
  final void Function(String columnKey, ACUITableSortDirection direction)?
  onSort;

  @override
  State<_TableHeaderCell<T>> createState() => _TableHeaderCellState<T>();
}

class _TableHeaderCellState<T> extends State<_TableHeaderCell<T>> {
  bool _hovered = false;
  bool _focused = false;

  bool get _sortable => widget.column.sortable && widget.onSort != null;

  void _activate() {
    if (!_sortable) return;
    final nextDirection =
        widget.sortColumnKey == widget.column.key &&
            widget.sortDirection == ACUITableSortDirection.ascending
        ? ACUITableSortDirection.descending
        : ACUITableSortDirection.ascending;
    widget.onSort!(widget.column.key, nextDirection);
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || !_sortable) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      _activate();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    final column = widget.column;
    Widget content;
    if (column.headerBuilder != null) {
      content = column.headerBuilder!();
    } else {
      final isActiveSort = widget.sortColumnKey == column.key;
      content = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              column.label,
              style: ACUITextStyles.labelLarge.copyWith(
                color: theme.bodyTextColor,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.28,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (_sortable && isActiveSort) ...[
            const SizedBox(width: 6),
            ACUISvgIcon(
              widget.sortDirection == ACUITableSortDirection.ascending
                  ? ACUISvgIcons.arrowUp
                  : ACUISvgIcons.arrowDown,
              size: 14,
              color: theme.primaryColor,
            ),
          ],
        ],
      );
    }

    Widget cell = AnimatedContainer(
      duration: ACUIAnimations.fast,
      curve: ACUIAnimations.standard,
      padding: widget.padding,
      alignment: _tableAlignment(column.alignment),
      color: _hovered && _sortable
          ? theme.secondaryBackgroundColor.withValues(alpha: 0.45)
          : ACUIReferenceColors.transparent,
      child: content,
    );
    if (_focused && _sortable) {
      cell = CustomPaint(
        foregroundPainter: _TableHeaderFocusRing(color: theme.primaryColor),
        child: cell,
      );
    }
    if (_sortable) {
      cell = Semantics(
        button: true,
        child: Focus(
          onFocusChange: (focused) => setState(() => _focused = focused),
          onKeyEvent: _handleKey,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _activate,
              child: cell,
            ),
          ),
        ),
      );
    }
    if (column.width != null) {
      return SizedBox(width: column.width, child: cell);
    }
    return Expanded(flex: column.flex, child: cell);
  }
}

class _TableHeaderFocusRing extends CustomPainter {
  const _TableHeaderFocusRing({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(1, 1, size.width - 2, size.height - 2),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_TableHeaderFocusRing oldDelegate) =>
      oldDelegate.color != color;
}
