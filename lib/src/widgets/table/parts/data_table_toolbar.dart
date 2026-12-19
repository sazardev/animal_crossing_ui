part of '../acui_data_table.dart';

/// Toolbar with search input, selection summary and bulk actions.
class _DataTableToolbar extends StatelessWidget {
  const _DataTableToolbar({
    required this.theme,
    required this.padding,
    required this.searchable,
    required this.searchController,
    required this.searchHint,
    required this.onSearch,
    required this.selectedCount,
    required this.showRowCount,
    required this.rowCount,
    required this.bulkActions,
  });

  final ACUIThemeData theme;
  final EdgeInsets padding;
  final bool searchable;
  final TextEditingController searchController;
  final String searchHint;
  final ValueChanged<String> onSearch;
  final int selectedCount;
  final bool showRowCount;
  final int rowCount;
  final List<Widget> bulkActions;

  bool get _hasSelection => selectedCount > 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      child: Row(
        children: [
          if (searchable)
            Expanded(
              child: ACUISearchBar(
                controller: searchController,
                placeholder: searchHint,
                onChanged: onSearch,
              ),
            ),
          if (searchable && (_hasSelection || showRowCount))
            const SizedBox(width: ACUISpacing.md),
          if (_hasSelection)
            _SelectionBadge(count: selectedCount, theme: theme)
          else if (showRowCount && !searchable)
            Text(
              '$rowCount items',
              style: ACUITextStyles.bodySmall.copyWith(
                color: theme.textColor.withValues(alpha: 0.6),
              ),
            ),
          if (_hasSelection && bulkActions.isNotEmpty) ...[
            const SizedBox(width: ACUISpacing.md),
            ...bulkActions.map(
              (action) => Padding(
                padding: const EdgeInsets.only(left: ACUISpacing.sm),
                child: action,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SelectionBadge extends StatelessWidget {
  const _SelectionBadge({required this.count, required this.theme});

  final int count;
  final ACUIThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ACUISpacing.md,
        vertical: ACUISpacing.sm,
      ),
      decoration: BoxDecoration(
        color: theme.primaryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(ACUIBorderRadius.sm),
      ),
      child: Text(
        '$count selected',
        style: ACUITextStyles.bodyMedium.copyWith(
          color: theme.primaryColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
