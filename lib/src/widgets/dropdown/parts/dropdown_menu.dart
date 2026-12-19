part of '../acui_dropdown.dart';

class _DropdownMenu<T> extends StatelessWidget {
  const _DropdownMenu({
    required this.items,
    required this.value,
    required this.highlightedIndex,
    required this.textColor,
    required this.menuBackground,
    required this.onSelected,
  });

  final List<ACUIDropdownItem<T>> items;
  final T? value;
  final int highlightedIndex;
  final Color textColor;
  final Color menuBackground;
  final ValueChanged<T?> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxHeight: 280),
      decoration: BoxDecoration(
        color: menuBackground,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.dropdownMenu),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < items.length; i++)
              _DropdownOption<T>(
                item: items[i],
                selected: items[i].value == value,
                highlighted: i == highlightedIndex,
                textColor: textColor,
                onTap: () => onSelected(items[i].value),
              ),
          ],
        ),
      ),
    );
  }
}

class _DropdownOption<T> extends StatefulWidget {
  const _DropdownOption({
    required this.item,
    required this.selected,
    required this.highlighted,
    required this.textColor,
    required this.onTap,
  });

  final ACUIDropdownItem<T> item;
  final bool selected;
  final bool highlighted;
  final Color textColor;
  final VoidCallback onTap;

  @override
  State<_DropdownOption<T>> createState() => _DropdownOptionState<T>();
}

class _DropdownOptionState<T> extends State<_DropdownOption<T>> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final emphasized = _hovered || widget.highlighted || widget.selected;
    return Semantics(
      button: true,
      selected: widget.selected,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: Stack(
            children: [
              if (widget.selected)
                Positioned.fill(
                  child: Center(
                    child: Container(
                      height: 14,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: ACUIColors.focusYellow.withValues(alpha: 0.30),
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 30, 10),
                child: Row(
                  children: [
                    SizedBox(
                      width: 14,
                      child: _hovered
                          ? CustomPaint(
                              size: const Size(10, 14),
                              painter: _CursorTrianglePainter(),
                            )
                          : null,
                    ),
                    Expanded(
                      child: DefaultTextStyle(
                        style: ACUITextStyles.bodyMedium.copyWith(
                          fontSize: 14,
                          fontWeight: emphasized
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: widget.textColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        child: widget.item.child,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CursorTrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = ACUIReferenceColors.selectCursor);
  }

  @override
  bool shouldRepaint(_CursorTrianglePainter oldDelegate) => false;
}
