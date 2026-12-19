part of '../acui_data_table.dart';

class _PageSizeMenuButton extends StatefulWidget {
  const _PageSizeMenuButton({
    required this.theme,
    required this.pageSize,
    required this.options,
    required this.onChanged,
  });

  final ACUIThemeData theme;
  final int pageSize;
  final List<int> options;
  final ValueChanged<int> onChanged;

  @override
  State<_PageSizeMenuButton> createState() => _PageSizeMenuButtonState();
}

class _PageSizeMenuButtonState extends State<_PageSizeMenuButton> {
  bool _hovered = false;
  bool _focused = false;

  void _open() => _showPageSizeMenu(context);

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      _open();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    return Semantics(
      button: true,
      label: 'Rows per page: ${widget.pageSize}',
      child: Focus(
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: _handleKey,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _open,
            child: AnimatedContainer(
              duration: ACUIAnimations.fast,
              curve: ACUIAnimations.standard,
              height: 32,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: theme.inputColor,
                borderRadius: BorderRadius.circular(50),
                border: _focused
                    ? Border.all(color: theme.focusColor, width: 2)
                    : null,
                boxShadow: _hovered
                    ? [
                        const BoxShadow(
                          color: ACUIColors.shadowInputHover,
                          offset: Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${widget.pageSize}',
                    style: ACUITextStyles.bodyMedium.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: theme.textMutedColor,
                    ),
                  ),
                  const SizedBox(width: 6),
                  ExcludeSemantics(
                    child: CustomPaint(
                      size: const Size(10, 6),
                      painter: _PageSizeCaretPainter(
                        color: theme.textSecondaryColor,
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

  void _showPageSizeMenu(BuildContext context) {
    final button = context.findRenderObject()! as RenderBox;
    final overlay =
        Overlay.of(context).context.findRenderObject()! as RenderBox;
    final offset = button.localToGlobal(Offset.zero, ancestor: overlay);
    showGeneralDialog<void>(
      context: context,
      barrierColor: ACUIReferenceColors.transparent,
      barrierDismissible: true,
      barrierLabel: 'Page size menu',
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: () => Navigator.pop(dialogContext),
                child: const SizedBox.expand(),
              ),
            ),
            Positioned(
              left: offset.dx,
              bottom: overlay.size.height - offset.dy + 4,
              child: _PageSizeMenu(
                theme: widget.theme,
                current: widget.pageSize,
                options: widget.options,
                onSelected: (size) {
                  Navigator.pop(dialogContext);
                  widget.onChanged(size);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PageSizeCaretPainter extends CustomPainter {
  const _PageSizeCaretPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path()
      ..moveTo(1, 1)
      ..lineTo(size.width / 2, size.height - 1)
      ..lineTo(size.width - 1, 1);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_PageSizeCaretPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _PageSizeMenu extends StatelessWidget {
  const _PageSizeMenu({
    required this.theme,
    required this.current,
    required this.options,
    required this.onSelected,
  });

  final ACUIThemeData theme;
  final int current;
  final List<int> options;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: theme.inputColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.borderLightColor, width: 1.5),
        boxShadow: ACUIShadows.notification,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final size in options)
            Semantics(
              button: true,
              selected: size == current,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onSelected(size),
                child: Container(
                  constraints: const BoxConstraints(minWidth: 96),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 7,
                  ),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: size == current
                        ? theme.primaryBackgroundColor
                        : ACUIReferenceColors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$size',
                    style: ACUITextStyles.bodyMedium.copyWith(
                      fontSize: 13,
                      color: size == current
                          ? theme.primaryColor
                          : theme.textColor,
                      fontWeight: size == current
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
