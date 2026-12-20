part of '../acui_data_table.dart';

/// Footer pagination bar with page-size menu and previous/next buttons.
class _DataTablePagination extends StatelessWidget {
  const _DataTablePagination({
    required this.theme,
    required this.padding,
    required this.startRow,
    required this.endRow,
    required this.totalRows,
    required this.currentPage,
    required this.totalPages,
    required this.pageSize,
    required this.pageSizeOptions,
    required this.onPageChanged,
    required this.onPageSizeChanged,
  });

  final ACUIThemeData theme;
  final EdgeInsets padding;
  final int startRow;
  final int endRow;
  final int totalRows;
  final int currentPage;
  final int totalPages;
  final int pageSize;
  final List<int> pageSizeOptions;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<int> onPageSizeChanged;

  @override
  Widget build(BuildContext context) {
    final secondaryStyle = ACUITextStyles.bodySmall.copyWith(
      color: theme.textMutedColor,
    );
    return Padding(
      padding: padding,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: ACUISpacing.md,
        runSpacing: ACUISpacing.sm,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Rows per page:', style: secondaryStyle),
              const SizedBox(width: ACUISpacing.sm),
              _PageSizeMenuButton(
                theme: theme,
                pageSize: pageSize,
                options: pageSizeOptions,
                onChanged: onPageSizeChanged,
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$startRow-$endRow of $totalRows',
                style: secondaryStyle,
              ),
              const SizedBox(width: ACUISpacing.md),
              _PageButton(
                key: const ValueKey('acui-pagination-prev'),
                icon: ACUISvgIcons.arrowLeft,
                semanticLabel: 'Previous page',
                enabled: currentPage > 0,
                onTap: () => onPageChanged(currentPage - 1),
                theme: theme,
              ),
              const SizedBox(width: ACUISpacing.xs),
              _PageButton(
                key: const ValueKey('acui-pagination-next'),
                icon: ACUISvgIcons.arrowRight,
                semanticLabel: 'Next page',
                enabled: currentPage < totalPages - 1,
                onTap: () => onPageChanged(currentPage + 1),
                theme: theme,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PageButton extends StatefulWidget {
  const _PageButton({
    required this.icon,
    required this.semanticLabel,
    required this.enabled,
    required this.onTap,
    required this.theme,
    super.key,
  });

  final String icon;
  final String semanticLabel;
  final bool enabled;
  final VoidCallback onTap;
  final ACUIThemeData theme;

  @override
  State<_PageButton> createState() => _PageButtonState();
}

class _PageButtonState extends State<_PageButton> {
  bool _hovered = false;
  bool _focused = false;

  void _activate() {
    if (widget.enabled) widget.onTap();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || !widget.enabled) {
      return KeyEventResult.ignored;
    }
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
    final foreground = widget.enabled
        ? theme.bodyTextColor
        : theme.textDisabledColor;
    final Widget button = AnimatedContainer(
      duration: ACUIAnimations.fast,
      curve: ACUIAnimations.standard,
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: widget.enabled && _hovered
            ? theme.primaryBackgroundColor
            : ACUIReferenceColors.transparent,
        shape: BoxShape.circle,
        border: _focused && widget.enabled
            ? Border.all(color: theme.focusColor, width: 2)
            : null,
      ),
      child: ExcludeSemantics(
        child: ACUISvgIcon(
          widget.icon,
          size: 16,
          color: widget.enabled && _hovered ? theme.primaryColor : foreground,
        ),
      ),
    );
    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: widget.semanticLabel,
      child: Focus(
        canRequestFocus: widget.enabled,
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: _handleKey,
        child: MouseRegion(
          cursor: widget.enabled
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.enabled ? _activate : null,
            child: button,
          ),
        ),
      ),
    );
  }
}
