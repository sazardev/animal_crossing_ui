/// Table utilities for sorting, filtering, and pagination.
///
/// These helpers make working with ACUITable and ACUIDataTable easier by
/// providing common operations out of the box. Like having Blathers organize
/// your museum collection for you!
library;

import 'package:flutter/widgets.dart';
import 'acui_table.dart';

/// Utility class for common table operations.
///
/// Provides static methods for sorting, filtering, and paginating data.
/// Works with any data type, making it flexible for various use cases.
///
/// ## Quick start
///
/// ```dart
/// // Sort a list of villagers by name
/// final sorted = ACUITableUtils.sort(
///   villagers,
///   (a, b) => a.name.compareTo(b.name),
///   ACUITableSortDirection.ascending,
/// );
///
/// // Filter villagers by species
/// final cats = ACUITableUtils.filter(
///   villagers,
///   (v) => v.species == 'Cat',
/// );
///
/// // Paginate results
/// final page = ACUITableUtils.paginate(villagers, page: 0, pageSize: 10);
/// ```
class ACUITableUtils {
  ACUITableUtils._();

  /// Sorts a list based on a comparator and direction.
  ///
  /// Returns a new sorted list, leaving the original unchanged.
  ///
  /// ```dart
  /// final sorted = ACUITableUtils.sort(
  ///   items,
  ///   (a, b) => a.price.compareTo(b.price),
  ///   ACUITableSortDirection.descending,
  /// );
  /// ```
  static List<T> sort<T>(
    List<T> items,
    int Function(T a, T b) comparator,
    ACUITableSortDirection direction,
  ) {
    final sorted = List<T>.from(items);
    sorted.sort((a, b) {
      final result = comparator(a, b);
      return direction == ACUITableSortDirection.ascending ? result : -result;
    });
    return sorted;
  }

  /// Sorts a list by a specific field extracted from each item.
  ///
  /// The field must be Comparable (String, num, DateTime, etc.).
  ///
  /// ```dart
  /// final sorted = ACUITableUtils.sortBy(
  ///   villagers,
  ///   (v) => v.name,
  ///   ACUITableSortDirection.ascending,
  /// );
  /// ```
  static List<T> sortBy<T, K extends Comparable<dynamic>>(
    List<T> items,
    K Function(T item) keyExtractor,
    ACUITableSortDirection direction,
  ) {
    return sort(
      items,
      (a, b) => keyExtractor(a).compareTo(keyExtractor(b)),
      direction,
    );
  }

  /// Filters a list based on a predicate function.
  ///
  /// Returns a new filtered list.
  ///
  /// ```dart
  /// final available = ACUITableUtils.filter(
  ///   items,
  ///   (item) => item.inStock,
  /// );
  /// ```
  static List<T> filter<T>(List<T> items, bool Function(T item) predicate) {
    return items.where(predicate).toList();
  }

  /// Filters a list by a text search query across multiple fields.
  ///
  /// Case-insensitive by default. Each field extractor returns a string
  /// to search within.
  ///
  /// ```dart
  /// final results = ACUITableUtils.search(
  ///   villagers,
  ///   'cat',
  ///   [
  ///     (v) => v.name,
  ///     (v) => v.species,
  ///     (v) => v.catchphrase,
  ///   ],
  /// );
  /// ```
  static List<T> search<T>(
    List<T> items,
    String query, {
    required List<String Function(T item)> fieldExtractors,
    bool caseSensitive = false,
  }) {
    if (query.isEmpty) return items;

    final searchQuery = caseSensitive ? query : query.toLowerCase();

    return items.where((item) {
      for (final extractor in fieldExtractors) {
        final value = extractor(item);
        final compareValue = caseSensitive ? value : value.toLowerCase();
        if (compareValue.contains(searchQuery)) {
          return true;
        }
      }
      return false;
    }).toList();
  }

  /// Returns a paginated subset of items.
  ///
  /// ```dart
  /// final pageData = ACUITableUtils.paginate(
  ///   items,
  ///   page: 2,
  ///   pageSize: 10,
  /// );
  /// // Returns items 20-29 (3rd page, 0-indexed)
  /// ```
  static List<T> paginate<T>(
    List<T> items, {
    required int page,
    required int pageSize,
  }) {
    if (items.isEmpty) return [];

    final start = page * pageSize;
    if (start >= items.length) return [];

    final end = (start + pageSize).clamp(0, items.length);
    return items.sublist(start, end);
  }

  /// Calculates total number of pages.
  ///
  /// ```dart
  /// final totalPages = ACUITableUtils.pageCount(items.length, pageSize: 10);
  /// ```
  static int pageCount(int totalItems, {required int pageSize}) {
    if (totalItems == 0) return 1;
    return (totalItems / pageSize).ceil();
  }

  /// Groups items by a key extractor.
  ///
  /// Returns a map where keys are the grouped values and values are lists
  /// of items in each group.
  ///
  /// ```dart
  /// final bySpecies = ACUITableUtils.groupBy(
  ///   villagers,
  ///   (v) => v.species,
  /// );
  /// // {'Cat': [Villager, ...], 'Dog': [Villager, ...], ...}
  /// ```
  static Map<K, List<T>> groupBy<T, K>(
    List<T> items,
    K Function(T item) keyExtractor,
  ) {
    final groups = <K, List<T>>{};
    for (final item in items) {
      final key = keyExtractor(item);
      groups.putIfAbsent(key, () => []).add(item);
    }
    return groups;
  }

  /// Counts items matching a predicate.
  ///
  /// ```dart
  /// final inStockCount = ACUITableUtils.count(items, (i) => i.inStock);
  /// ```
  static int count<T>(List<T> items, bool Function(T item) predicate) {
    return items.where(predicate).length;
  }

  /// Returns distinct items based on a key.
  ///
  /// ```dart
  /// final uniqueSpecies = ACUITableUtils.distinct(
  ///   villagers,
  ///   (v) => v.species,
  /// );
  /// ```
  static List<T> distinct<T, K>(
    List<T> items,
    K Function(T item) keyExtractor,
  ) {
    final seen = <K>{};
    return items.where((item) {
      final key = keyExtractor(item);
      if (seen.contains(key)) return false;
      seen.add(key);
      return true;
    }).toList();
  }

  /// Combines sort, filter, and paginate in one operation.
  ///
  /// Useful for implementing table state in one call.
  ///
  /// ```dart
  /// final result = ACUITableUtils.process(
  ///   allItems,
  ///   filter: (item) => item.category == selectedCategory,
  ///   sortBy: (item) => item.name,
  ///   sortDirection: ACUITableSortDirection.ascending,
  ///   page: currentPage,
  ///   pageSize: 10,
  /// );
  /// ```
  static ACUITableProcessResult<T> process<T, K extends Comparable<dynamic>>(
    List<T> items, {
    bool Function(T item)? filter,
    K Function(T item)? sortBy,
    ACUITableSortDirection? sortDirection,
    int? page,
    int? pageSize,
  }) {
    var result = List<T>.from(items);

    // Filter
    if (filter != null) {
      result = result.where(filter).toList();
    }

    final totalFiltered = result.length;

    // Sort
    if (sortBy != null && sortDirection != null) {
      result = ACUITableUtils.sortBy(result, sortBy, sortDirection);
    }

    // Paginate
    if (page != null && pageSize != null) {
      result = paginate(result, page: page, pageSize: pageSize);
    }

    return ACUITableProcessResult(
      items: result,
      totalItems: items.length,
      filteredItems: totalFiltered,
      currentPage: page ?? 0,
      pageSize: pageSize ?? result.length,
      totalPages: pageSize != null
          ? pageCount(totalFiltered, pageSize: pageSize)
          : 1,
    );
  }
}

/// Result of ACUITableUtils.process() containing processed data and metadata.
class ACUITableProcessResult<T> {
  const ACUITableProcessResult({
    required this.items,
    required this.totalItems,
    required this.filteredItems,
    required this.currentPage,
    required this.pageSize,
    required this.totalPages,
  });

  /// The processed items for the current page.
  final List<T> items;

  /// Total number of items before any filtering.
  final int totalItems;

  /// Number of items after filtering (before pagination).
  final int filteredItems;

  /// Current page index (0-based).
  final int currentPage;

  /// Number of items per page.
  final int pageSize;

  /// Total number of pages.
  final int totalPages;

  /// Whether there are more pages after the current one.
  bool get hasNextPage => currentPage < totalPages - 1;

  /// Whether there are pages before the current one.
  bool get hasPreviousPage => currentPage > 0;

  /// First item index on current page (1-based for display).
  int get startIndex => currentPage * pageSize + 1;

  /// Last item index on current page (1-based for display).
  int get endIndex => (startIndex + items.length - 1).clamp(1, filteredItems);
}

/// Column configuration builder for cleaner table setup.
///
/// ```dart
/// final columns = ACUITableColumnBuilder<Villager>()
///   .add(key: 'name', label: 'Name', sortable: true)
///   .add(key: 'species', label: 'Species')
///   .addCustom(
///     key: 'status',
///     label: 'Status',
///     cellBuilder: (v) => ACUIChip(label: v.status),
///   )
///   .build();
/// ```
class ACUITableColumnBuilder<T> {
  final List<ACUITableColumn<T>> _columns = [];

  /// Adds a simple text column.
  ACUITableColumnBuilder<T> add({
    required String key,
    required String label,
    double? width,
    int flex = 1,
    ACUITableColumnAlignment alignment = ACUITableColumnAlignment.start,
    bool sortable = false,
  }) {
    _columns.add(
      ACUITableColumn<T>(
        key: key,
        label: label,
        width: width,
        flex: flex,
        alignment: alignment,
        sortable: sortable,
      ),
    );
    return this;
  }

  /// Adds a column with custom cell builder.
  ACUITableColumnBuilder<T> addCustom({
    required String key,
    required String label,
    required Widget Function(T row) cellBuilder,
    double? width,
    int flex = 1,
    ACUITableColumnAlignment alignment = ACUITableColumnAlignment.start,
    bool sortable = false,
    int Function(T a, T b)? comparator,
  }) {
    _columns.add(
      ACUITableColumn<T>(
        key: key,
        label: label,
        width: width,
        flex: flex,
        alignment: alignment,
        sortable: sortable,
        cellBuilder: cellBuilder,
        comparator: comparator,
      ),
    );
    return this;
  }

  /// Adds an action column (typically for buttons).
  ACUITableColumnBuilder<T> addActions({
    required Widget Function(T row) builder,
    String label = '',
    double width = 100,
  }) {
    _columns.add(
      ACUITableColumn<T>(
        key: '__actions__',
        label: label,
        width: width,
        alignment: ACUITableColumnAlignment.end,
        cellBuilder: builder,
      ),
    );
    return this;
  }

  /// Returns the built column list.
  List<ACUITableColumn<T>> build() => List.unmodifiable(_columns);
}
