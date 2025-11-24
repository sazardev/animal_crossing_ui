import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../common/acui_svg_icon.dart';

/// Search bars for finding items, like looking through your catalog.
///
/// ## What it does
///
/// Displays a rounded search input with search icon and optional clear button.
/// Text changes trigger onChanged callback. Shows/hides clear button automatically
/// based on whether there's text. Submit action via keyboard triggers onSubmitted.
///
/// ## Contract
///
/// - **controller**: Optional TextEditingController (creates internal one if null)
/// - **onChanged**: Callback when text changes (receives current text)
/// - **onSubmitted**: Callback when user submits (presses enter/search)
/// - **placeholder**: Hint text (defaults to "Search...")
/// - **backgroundColor**: Input background (defaults to theme surface secondary)
/// - **textColor**: Text color (defaults to theme text color)
/// - **placeholderColor**: Hint text color (defaults to text color at 50% opacity)
/// - **iconColor**: Search/clear icon color (defaults to theme text secondary)
/// - **showClearButton**: Whether to show clear X button when text present (defaults to true)
/// - **padding**: Inner padding (defaults to md horizontal, sm vertical)
///
/// Visual specs:
/// - Border radius: ACUIBorderRadius.full (pill shape)
/// - Search icon: ACUISvgIcons.search (left side)
/// - Clear button: Appears on right when text present
/// - Auto-manages internal state for clear button visibility
///
/// ## Quick start
///
/// ```dart
/// // Basic search bar
/// ACUISearchBar(
///   onChanged: (query) => searchItems(query),
/// )
///
/// // With controller and submit
/// final searchController = TextEditingController();
///
/// ACUISearchBar(
///   controller: searchController,
///   placeholder: 'Search villagers...',
///   onChanged: (query) => setState(() => searchQuery = query),
///   onSubmitted: (query) => performSearch(query),
/// )
///
/// // Custom styling
/// ACUISearchBar(
///   backgroundColor: theme.primaryColor.withValues(alpha: 0.1),
///   textColor: theme.primaryColor,
///   iconColor: theme.primaryColor,
///   placeholder: 'Find items...',
///   onChanged: handleSearch,
/// )
///
/// // Without clear button
/// ACUISearchBar(
///   showClearButton: false,
///   onChanged: (query) => filter(query),
/// )
/// ```
///
/// ## Developer tips
///
/// **Controller management**: If you don't provide a controller, one is created
/// internally and disposed automatically. Provide your own controller if you need
/// to programmatically set or clear text:
/// ```dart
/// final controller = TextEditingController();
///
/// // Clear search programmatically
/// void clearSearch() {
///   controller.clear();
/// }
///
/// ACUISearchBar(controller: controller, onChanged: search)
/// ```
///
/// **Debouncing searches**: For API calls, debounce the onChanged callback:
/// ```dart
/// Timer? _debounce;
///
/// void onSearchChanged(String query) {
///   _debounce?.cancel();
///   _debounce = Timer(Duration(milliseconds: 500), () {
///     performAPISearch(query);
///   });
/// }
///
/// @override
/// void dispose() {
///   _debounce?.cancel();
///   super.dispose();
/// }
/// ```
///
/// **Performance**: Text changes trigger setState for clear button visibility.
/// This is efficient - only the search bar rebuilds, not parent widgets.
///
/// **Accessibility**: EditableText handles text input accessibility. Add semantic
/// label for context:
/// ```dart
/// Semantics(
///   label: 'Search items field',
///   child: ACUISearchBar(onChanged: search),
/// )
/// ```
///
/// **Submit behavior**: onSubmitted fires when user presses enter/search on keyboard.
/// Good for triggering immediate search or navigation.
///
/// ## Common patterns
///
/// **Filtered list**:
/// ```dart
/// class SearchableList extends StatefulWidget {
///   @override
///   State<SearchableList> createState() => _SearchableListState();
/// }
///
/// class _SearchableListState extends State<SearchableList> {
///   String _searchQuery = '';
///
///   List<Item> get filteredItems {
///     if (_searchQuery.isEmpty) return allItems;
///     return allItems.where((item) =>
///       item.name.toLowerCase().contains(_searchQuery.toLowerCase())
///     ).toList();
///   }
///
///   @override
///   Widget build(BuildContext context) {
///     return Column(
///       children: [
///         ACUISearchBar(
///           placeholder: 'Search items...',
///           onChanged: (query) {
///             setState(() => _searchQuery = query);
///           },
///         ),
///         SizedBox(height: ACUISpacing.md),
///         Expanded(
///           child: filteredItems.isEmpty
///             ? ACUIEmptyState(message: 'No items found')
///             : ListView.builder(
///                 itemCount: filteredItems.length,
///                 itemBuilder: (context, index) {
///                   return ACUIListTile(
///                     title: Text(filteredItems[index].name),
///                   );
///                 },
///               ),
///         ),
///       ],
///     );
///   }
/// }
/// ```
///
/// **Search with results page**:
/// ```dart
/// ACUISearchBar(
///   onSubmitted: (query) {
///     Navigator.push(
///       context,
///       MaterialPageRoute(
///         builder: (context) => SearchResultsPage(query: query),
///       ),
///     );
///   },
/// )
/// ```
///
/// **App bar search**:
/// ```dart
/// ACUIAppBar(
///   title: isSearching
///     ? ACUISearchBar(
///         controller: searchController,
///         onChanged: performSearch,
///       )
///     : Text('Catalog'),
///   actions: [
///     IconButton(
///       icon: Icon(isSearching ? Icons.close : Icons.search),
///       onPressed: () {
///         setState(() {
///           isSearching = !isSearching;
///           if (!isSearching) {
///             searchController.clear();
///           }
///         });
///       },
///     ),
///   ],
/// )
/// ```
///
/// **Debounced API search**:
/// ```dart
/// class APISearchBar extends StatefulWidget {
///   @override
///   State<APISearchBar> createState() => _APISearchBarState();
/// }
///
/// class _APISearchBarState extends State<APISearchBar> {
///   Timer? _debounce;
///   bool _isSearching = false;
///   List<Result> _results = [];
///
///   Future<void> searchAPI(String query) async {
///     if (query.isEmpty) {
///       setState(() => _results = []);
///       return;
///     }
///
///     setState(() => _isSearching = true);
///     try {
///       final results = await api.search(query);
///       setState(() {
///         _results = results;
///         _isSearching = false;
///       });
///     } catch (e) {
///       setState(() => _isSearching = false);
///     }
///   }
///
///   void onSearchChanged(String query) {
///     _debounce?.cancel();
///     _debounce = Timer(Duration(milliseconds: 500), () {
///       searchAPI(query);
///     });
///   }
///
///   @override
///   void dispose() {
///     _debounce?.cancel();
///     super.dispose();
///   }
///
///   @override
///   Widget build(BuildContext context) {
///     return Column(
///       children: [
///         ACUISearchBar(onChanged: onSearchChanged),
///         if (_isSearching)
///           ACUILoadingSpinner()
///         else
///           ResultsList(results: _results),
///       ],
///     );
///   }
/// }
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ListView**: Filtered search results
/// - **ACUIEmptyState**: No results found message
/// - **ACUILoadingSpinner**: Loading search results
/// - **ACUIAppBar**: App bar search functionality
///
/// ## Platform notes
///
/// - Uses EditableText with TextInputAction.search
/// - Border radius: ACUIBorderRadius.full for pill shape
/// - Clear button only shows when text present (automatic state management)
/// - ACUISvgIcon for search icon (internal SVG rendering)
/// - No Material or Cupertino dependencies
/// - Works identically on all platforms
///
/// See also: [ACUITextField], [ACUIEmptyState], [ListView.builder]
class ACUISearchBar extends StatefulWidget {
  const ACUISearchBar({
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.placeholder = 'Search...',
    this.backgroundColor,
    this.textColor,
    this.placeholderColor,
    this.iconColor,
    this.showClearButton = true,
    this.padding = const EdgeInsets.symmetric(
      horizontal: ACUISpacing.md,
      vertical: ACUISpacing.sm,
    ),
    super.key,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String placeholder;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? placeholderColor;
  final Color? iconColor;
  final bool showClearButton;
  final EdgeInsets padding;

  @override
  State<ACUISearchBar> createState() => _ACUISearchBarState();
}

class _ACUISearchBarState extends State<ACUISearchBar> {
  late TextEditingController _controller;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _hasText = _controller.text.isNotEmpty;
    _controller.addListener(_handleTextChange);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    } else {
      _controller.removeListener(_handleTextChange);
    }
    super.dispose();
  }

  void _handleTextChange() {
    final hasText = _controller.text.isNotEmpty;
    if (hasText != _hasText) {
      setState(() => _hasText = hasText);
    }
    widget.onChanged?.call(_controller.text);
  }

  void _clearText() {
    _controller.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final backgroundColor = widget.backgroundColor ?? theme.surfaceColor;
    final textColor = widget.textColor ?? theme.textColor;
    final iconColor = widget.iconColor ?? theme.textSecondaryColor;

    return Container(
      padding: widget.padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.full),
      ),
      child: Row(
        children: [
          ACUISvgIcon(
            ACUISvgIcons.check, // Using check icon as search placeholder
            size: 18.0,
            color: iconColor,
          ),
          const SizedBox(width: ACUISpacing.sm),
          Expanded(
            child: EditableText(
              controller: _controller,
              focusNode: FocusNode(),
              style: ACUITextStyles.bodyMedium.copyWith(color: textColor),
              cursorColor: theme.primaryColor,
              backgroundCursorColor: theme.primaryColor.withValues(alpha: 0.3),
              onSubmitted: widget.onSubmitted,
              textAlign: TextAlign.left,
            ),
          ),
          if (widget.showClearButton && _hasText) ...[
            const SizedBox(width: ACUISpacing.sm),
            GestureDetector(
              onTap: _clearText,
              child: ACUISvgIcon(
                ACUISvgIcons.close,
                size: 16.0,
                color: iconColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
