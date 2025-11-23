import 'package:flutter/widgets.dart';
import '../../theme/acui_spacing.dart';

/// Scrollable lists with automatic spacing, like your inventory rows.
///
/// ## What it does
///
/// Displays children in scrollable list (vertical or horizontal) with automatic
/// spacing between items. Two variants: ACUIListView (takes children list) and
/// ACUIListViewBuilder (generates with itemBuilder, uses ListView.separated for
/// efficiency). Adds SizedBox spacing automatically between items. Simple
/// wrapper for common list patterns without manual spacing.
///
/// ## Contract
///
/// **ACUIListView**:
/// - **children**: List of widgets to display (required)
/// - **spacing**: Gap between items (defaults to ACUISpacing.xs = 4px)
/// - **padding**: Outer padding around list (defaults to EdgeInsets.zero)
/// - **scrollDirection**: Axis.vertical or Axis.horizontal (defaults to vertical)
///
/// **ACUIListViewBuilder**:
/// - **itemCount**: Number of items to generate (required)
/// - **itemBuilder**: (context, index) => Widget callback (required)
/// - **spacing**: Gap between items (defaults to ACUISpacing.xs = 4px)
/// - **padding**: Outer padding around list (defaults to EdgeInsets.zero)
/// - **scrollDirection**: Axis.vertical or Axis.horizontal (defaults to vertical)
///
/// Implementation:
/// - ACUIListView: Uses SingleChildScrollView with Column/Row and SizedBox spacing
/// - ACUIListViewBuilder: Uses ListView.separated with SizedBox separator
/// - Automatically adds spacing between all items except after last item
///
/// ## Quick start
///
/// ```dart
/// // Basic vertical list
/// ACUIListView(
///   children: [
///     ACUICard(child: Text('Item 1')),
///     ACUICard(child: Text('Item 2')),
///     ACUICard(child: Text('Item 3')),
///   ],
/// )
///
/// // Custom spacing
/// ACUIListView(
///   spacing: ACUISpacing.md,
///   padding: EdgeInsets.all(ACUISpacing.md),
///   children: [
///     ACUIListTile(title: Text('Home')),
///     ACUIListTile(title: Text('Profile')),
///     ACUIListTile(title: Text('Settings')),
///   ],
/// )
///
/// // Horizontal list
/// ACUIListView(
///   scrollDirection: Axis.horizontal,
///   spacing: ACUISpacing.sm,
///   children: [
///     ACUIChip(label: 'Filter 1'),
///     ACUIChip(label: 'Filter 2'),
///     ACUIChip(label: 'Filter 3'),
///   ],
/// )
///
/// // Builder variant (efficient for many items)
/// ACUIListViewBuilder(
///   itemCount: 100,
///   spacing: ACUISpacing.sm,
///   itemBuilder: (context, index) {
///     return ACUIListTile(
///       title: Text('Item ${index + 1}'),
///     );
///   },
/// )
/// ```
///
/// ## Developer tips
///
/// **When to use which variant**:
/// - **ACUIListView**: Small known lists (5-20 items), already have widget list
/// - **ACUIListViewBuilder**: Large/dynamic lists (50+ items), generating from data
///
/// Builder is more efficient for large lists because it uses ListView.separated
/// which only builds visible items (viewport recycling).
///
/// **Spacing options**:
/// ```dart
/// ACUISpacing.xxs  // 2px  - Very tight
/// ACUISpacing.xs   // 4px  - Default, compact
/// ACUISpacing.sm   // 8px  - Comfortable
/// ACUISpacing.md   // 16px - Spacious
/// ACUISpacing.lg   // 24px - Very spacious
/// ```
///
/// **Scrollable parent**: Both variants are scrollable by default. Don't wrap
/// in another ScrollView:
/// ```dart
/// // Bad - nested scrolling
/// SingleChildScrollView(
///   child: ACUIListView(children: items),
/// )
///
/// // Good - ACUIListView handles scrolling
/// ACUIListView(children: items)
/// ```
///
/// **Horizontal lists**: Perfect for chips, tags, image carousels:
/// ```dart
/// SizedBox(
///   height: 40,  // Give horizontal lists fixed height
///   child: ACUIListView(
///     scrollDirection: Axis.horizontal,
///     children: chips,
///   ),
/// )
/// ```
///
/// **Empty lists**: Both variants handle empty lists gracefully (show nothing).
/// Consider showing empty state:
/// ```dart
/// items.isEmpty
///   ? ACUIEmptyState(message: 'No items')
///   : ACUIListView(children: items)
/// ```
///
/// **Performance**: For very long lists (500+ items), consider:
/// - Use ACUIListViewBuilder instead of ACUIListView
/// - Or use Flutter's ListView.builder directly for maximum performance
/// - ACUIListView loads all children at once (good for <100 items)
///
/// ## Common patterns
///
/// **Menu list**:
/// ```dart
/// ACUIListView(
///   spacing: ACUISpacing.xs,
///   children: [
///     ACUIListTile(
///       leading: ACUIIcon(icon: Icons.home),
///       title: Text('Home'),
///       onTap: () => navigate('/home'),
///     ),
///     ACUIListTile(
///       leading: ACUIIcon(icon: Icons.person),
///       title: Text('Profile'),
///       onTap: () => navigate('/profile'),
///     ),
///     ACUIListTile(
///       leading: ACUIIcon(icon: Icons.settings),
///       title: Text('Settings'),
///       onTap: () => navigate('/settings'),
///     ),
///   ],
/// )
/// ```
///
/// **Search results**:
/// ```dart
/// class SearchResults extends StatelessWidget {
///   final List<Item> results;
///
///   const SearchResults({required this.results});
///
///   @override
///   Widget build(BuildContext context) {
///     if (results.isEmpty) {
///       return ACUIEmptyState(message: 'No results found');
///     }
///
///     return ACUIListViewBuilder(
///       itemCount: results.length,
///       spacing: ACUISpacing.md,
///       padding: EdgeInsets.all(ACUISpacing.md),
///       itemBuilder: (context, index) {
///         final item = results[index];
///         return ACUICard(
///           onTap: () => showDetail(item),
///           child: ACUIListTile(
///             title: Text(item.name),
///             subtitle: Text(item.description),
///           ),
///         );
///       },
///     );
///   }
/// }
/// ```
///
/// **Horizontal chips**:
/// ```dart
/// SizedBox(
///   height: 40,
///   child: ACUIListView(
///     scrollDirection: Axis.horizontal,
///     spacing: ACUISpacing.sm,
///     padding: EdgeInsets.symmetric(horizontal: ACUISpacing.md),
///     children: categories.map((category) {
///       final isSelected = selectedCategory == category;
///       return ACUIChip(
///         label: category,
///         onTap: () => setState(() => selectedCategory = category),
///         backgroundColor: isSelected
///           ? theme.primaryColor
///           : theme.surfaceSecondaryColor,
///       );
///     }).toList(),
///   ),
/// )
/// ```
///
/// **Settings sections**:
/// ```dart
/// ACUIListView(
///   spacing: ACUISpacing.lg,
///   padding: EdgeInsets.all(ACUISpacing.md),
///   children: [
///     ACUISection(
///       title: 'Account',
///       children: [
///         ACUIListTile(title: Text('Email'), trailing: Text(email)),
///         ACUIListTile(title: Text('Password'), onTap: changePassword),
///       ],
///     ),
///     ACUISection(
///       title: 'Preferences',
///       children: [
///         ACUIListTile(
///           title: Text('Notifications'),
///           trailing: ACUISwitch(
///             value: notificationsEnabled,
///             onChanged: (val) => setState(() => notificationsEnabled = val),
///           ),
///         ),
///         ACUIListTile(
///           title: Text('Theme'),
///           trailing: Text(selectedTheme),
///           onTap: showThemePicker,
///         ),
///       ],
///     ),
///   ],
/// )
/// ```
///
/// **Paginated data**:
/// ```dart
/// class PaginatedList extends StatefulWidget {
///   @override
///   State<PaginatedList> createState() => _PaginatedListState();
/// }
///
/// class _PaginatedListState extends State<PaginatedList> {
///   List<Item> items = [];
///   bool isLoading = false;
///
///   @override
///   void initState() {
///     super.initState();
///     loadMore();
///   }
///
///   Future<void> loadMore() async {
///     if (isLoading) return;
///     setState(() => isLoading = true);
///     final newItems = await api.fetchPage(items.length);
///     setState(() {
///       items.addAll(newItems);
///       isLoading = false;
///     });
///   }
///
///   @override
///   Widget build(BuildContext context) {
///     return ACUIListViewBuilder(
///       itemCount: items.length + 1,
///       spacing: ACUISpacing.sm,
///       itemBuilder: (context, index) {
///         if (index == items.length) {
///           // Load more indicator at end
///           return ACUILoadingSpinner();
///         }
///         return ACUICard(child: ItemCard(items[index]));
///       },
///     );
///   }
/// }
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUIListTile**: List items with leading/title/subtitle/trailing
/// - **ACUICard**: Card-based lists
/// - **ACUISection**: Grouped sections in lists
/// - **ACUIChip**: Horizontal filter chips
/// - **ACUIEmptyState**: Show when list empty
///
/// ## Platform notes
///
/// - ACUIListView: Uses SingleChildScrollView + Column/Row
/// - ACUIListViewBuilder: Uses ListView.separated (viewport recycling)
/// - Spacing: Automatic SizedBox between items
/// - No Material or Cupertino dependencies
/// - Works identically on all platforms
/// - Both variants handle vertical/horizontal scrolling
/// - Default spacing: ACUISpacing.xs (4px)
///
/// See also: [ListView.builder], [ACUIGridView], [ACUIListTile], [SingleChildScrollView]
class ACUIListView extends StatelessWidget {
  const ACUIListView({
    required this.children,
    this.spacing = ACUISpacing.xs,
    this.padding = EdgeInsets.zero,
    this.scrollDirection = Axis.vertical,
    super.key,
  });

  final List<Widget> children;
  final double spacing;
  final EdgeInsets padding;
  final Axis scrollDirection;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: scrollDirection,
      padding: padding,
      child: scrollDirection == Axis.vertical
          ? Column(children: _buildChildrenWithSpacing())
          : Row(children: _buildChildrenWithSpacing()),
    );
  }

  List<Widget> _buildChildrenWithSpacing() {
    final List<Widget> spacedChildren = [];
    for (int i = 0; i < children.length; i++) {
      spacedChildren.add(children[i]);
      if (i < children.length - 1) {
        spacedChildren.add(
          scrollDirection == Axis.vertical
              ? SizedBox(height: spacing)
              : SizedBox(width: spacing),
        );
      }
    }
    return spacedChildren;
  }
}

/// A builder variant of ACUIListView
class ACUIListViewBuilder extends StatelessWidget {
  const ACUIListViewBuilder({
    required this.itemCount,
    required this.itemBuilder,
    this.spacing = ACUISpacing.xs,
    this.padding = EdgeInsets.zero,
    this.scrollDirection = Axis.vertical,
    super.key,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double spacing;
  final EdgeInsets padding;
  final Axis scrollDirection;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: scrollDirection,
      padding: padding,
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      separatorBuilder: (context, index) {
        return scrollDirection == Axis.vertical
            ? SizedBox(height: spacing)
            : SizedBox(width: spacing);
      },
    );
  }
}
