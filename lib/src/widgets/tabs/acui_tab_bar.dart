import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Segmented control tabs for switching views, like Nook Phone apps.
///
/// ## What it does
///
/// Displays horizontal row of tabs with rounded background. Selected tab has
/// solid color fill, unselected tabs are transparent. Animates between selections
/// (200ms). Equal width tabs that expand to fill container. onTabSelected callback
/// fires when user taps tab. Use with ACUITabView to show corresponding content.
///
/// ## Contract
///
/// - **tabs**: List of tab label strings (required)
/// - **currentIndex**: Index of selected tab (required)
/// - **onTabSelected**: Callback when tab tapped, receives index (required)
/// - **backgroundColor**: Container background (defaults to theme surfaceColor)
/// - **selectedColor**: Selected tab fill color (defaults to theme primaryColor)
/// - **unselectedColor**: Unselected tab text color (defaults to theme textSecondaryColor)
///
/// Visual specs:
/// - Container padding: ACUISpacing.xxs (2px) all sides
/// - Container border radius: ACUIBorderRadius.lg
/// - Tab padding: ACUISpacing.md horizontal, ACUISpacing.sm vertical
/// - Tab border radius: ACUIBorderRadius.md
/// - Selected tab: Solid color background, white text
/// - Unselected tab: Transparent background, secondary text color
/// - Animation: 200ms color/background transition
/// - Tabs: Equal width, expand to fill
///
/// ## Quick start
///
/// ```dart
/// class TabExample extends StatefulWidget {
///   @override
///   State<TabExample> createState() => _TabExampleState();
/// }
///
/// class _TabExampleState extends State<TabExample> {
///   int _currentIndex = 0;
///
///   @override
///   Widget build(BuildContext context) {
///     return Column(
///       children: [
///         ACUITabBar(
///           tabs: ['Home', 'Profile', 'Settings'],
///           currentIndex: _currentIndex,
///           onTabSelected: (index) {
///             setState(() => _currentIndex = index);
///           },
///         ),
///         SizedBox(height: ACUISpacing.md),
///         ACUITabView(
///           currentIndex: _currentIndex,
///           children: [
///             HomePage(),
///             ProfilePage(),
///             SettingsPage(),
///           ],
///         ),
///       ],
///     );
///   }
/// }
///
/// // Custom colors
/// ACUITabBar(
///   tabs: ['Day', 'Week', 'Month'],
///   currentIndex: periodIndex,
///   onTabSelected: (index) => setState(() => periodIndex = index),
///   backgroundColor: Colors.grey.shade200,
///   selectedColor: Colors.blue,
///   unselectedColor: Colors.grey,
/// )
/// ```
///
/// ## Developer tips
///
/// **State management**: Track currentIndex in State or state management:
/// ```dart
/// int _currentIndex = 0;
///
/// ACUITabBar(
///   tabs: ['Tab 1', 'Tab 2'],
///   currentIndex: _currentIndex,
///   onTabSelected: (index) {
///     setState(() => _currentIndex = index);
///   },
/// )
/// ```
///
/// **With ACUITabView**: Sync currentIndex between both:
/// ```dart
/// Column(
///   children: [
///     ACUITabBar(
///       tabs: tabLabels,
///       currentIndex: _currentIndex,
///       onTabSelected: (i) => setState(() => _currentIndex = i),
///     ),
///     Expanded(
///       child: ACUITabView(
///         currentIndex: _currentIndex,
///         children: tabContents,
///       ),
///     ),
///   ],
/// )
/// ```
///
/// **Tab count**: Works best with 2-5 tabs. More tabs = narrower width per tab.
/// For 6+ tabs, consider scrollable tab bar or dropdown menu.
///
/// **Equal width**: All tabs have equal width (Expanded). For custom widths,
/// use Row with Flexible instead of copying this widget.
///
/// **Animation**: Background color and text color animate automatically with
/// AnimatedContainer (200ms). Smooth visual feedback for selections.
///
/// **Accessibility**: Tab labels should be concise (1-2 words). Consider adding
/// semantic labels for screen readers.
///
/// ## Common patterns
///
/// **Basic tabbed interface**:
/// ```dart
/// class TabbedPage extends StatefulWidget {
///   @override
///   State<TabbedPage> createState() => _TabbedPageState();
/// }
///
/// class _TabbedPageState extends State<TabbedPage> {
///   int _currentIndex = 0;
///
///   final tabs = ['Catalog', 'Inventory', 'Favorites'];
///   final tabContents = [
///     CatalogView(),
///     InventoryView(),
///     FavoritesView(),
///   ];
///
///   @override
///   Widget build(BuildContext context) {
///     return ACUIScaffold(
///       appBar: ACUIAppBar(title: Text('Items')),
///       body: Column(
///         children: [
///           Padding(
///             padding: EdgeInsets.all(ACUISpacing.md),
///             child: ACUITabBar(
///               tabs: tabs,
///               currentIndex: _currentIndex,
///               onTabSelected: (index) {
///                 setState(() => _currentIndex = index);
///               },
///             ),
///           ),
///           Expanded(
///             child: ACUITabView(
///               currentIndex: _currentIndex,
///               children: tabContents,
///             ),
///           ),
///         ],
///       ),
///     );
///   }
/// }
/// ```
///
/// **Time period selector**:
/// ```dart
/// enum TimePeriod { day, week, month, year }
///
/// class StatisticsView extends StatefulWidget {
///   @override
///   State<StatisticsView> createState() => _StatisticsViewState();
/// }
///
/// class _StatisticsViewState extends State<StatisticsView> {
///   TimePeriod _period = TimePeriod.week;
///
///   @override
///   Widget build(BuildContext context) {
///     return Column(
///       children: [
///         ACUITabBar(
///           tabs: ['Day', 'Week', 'Month', 'Year'],
///           currentIndex: _period.index,
///           onTabSelected: (index) {
///             setState(() => _period = TimePeriod.values[index]);
///           },
///         ),
///         SizedBox(height: ACUISpacing.lg),
///         StatisticsChart(period: _period),
///       ],
///     );
///   }
/// }
/// ```
///
/// **Filter toggle**:
/// ```dart
/// class FilteredList extends StatefulWidget {
///   @override
///   State<FilteredList> createState() => _FilteredListState();
/// }
///
/// class _FilteredListState extends State<FilteredList> {
///   int _filterIndex = 0;
///
///   List<Item> get filteredItems {
///     switch (_filterIndex) {
///       case 0: return allItems;
///       case 1: return favoriteItems;
///       case 2: return recentItems;
///       default: return allItems;
///     }
///   }
///
///   @override
///   Widget build(BuildContext context) {
///     return Column(
///       children: [
///         ACUITabBar(
///           tabs: ['All', 'Favorites', 'Recent'],
///           currentIndex: _filterIndex,
///           onTabSelected: (index) {
///             setState(() => _filterIndex = index);
///           },
///         ),
///         SizedBox(height: ACUISpacing.md),
///         Expanded(
///           child: ACUIListViewBuilder(
///             itemCount: filteredItems.length,
///             itemBuilder: (context, index) {
///               return ItemCard(filteredItems[index]);
///             },
///           ),
///         ),
///       ],
///     );
///   }
/// }
/// ```
///
/// **Settings categories**:
/// ```dart
/// class SettingsPage extends StatefulWidget {
///   @override
///   State<SettingsPage> createState() => _SettingsPageState();
/// }
///
/// class _SettingsPageState extends State<SettingsPage> {
///   int _categoryIndex = 0;
///
///   @override
///   Widget build(BuildContext context) {
///     return ACUIScaffold(
///       appBar: ACUIAppBar(title: Text('Settings')),
///       body: Padding(
///         padding: EdgeInsets.all(ACUISpacing.md),
///         child: Column(
///           children: [
///             ACUITabBar(
///               tabs: ['General', 'Account', 'Privacy'],
///               currentIndex: _categoryIndex,
///               onTabSelected: (index) {
///                 setState(() => _categoryIndex = index);
///               },
///             ),
///             SizedBox(height: ACUISpacing.lg),
///             Expanded(
///               child: ACUITabView(
///                 currentIndex: _categoryIndex,
///                 children: [
///                   GeneralSettings(),
///                   AccountSettings(),
///                   PrivacySettings(),
///                 ],
///               ),
///             ),
///           ],
///         ),
///       ),
///     );
///   }
/// }
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUITabView**: Show content for selected tab
/// - **IndexedStack**: Alternative to ACUITabView
/// - **ACUIScaffold**: Tabs in app body
/// - **Column**: Vertical layout with tab bar + content
///
/// ## Platform notes
///
/// - Uses Row with Expanded for equal-width tabs
/// - AnimatedContainer for smooth color transitions (200ms)
/// - GestureDetector for tap handling
/// - No Material or Cupertino dependencies
/// - Works identically on all platforms
/// - Rounded segmented control style
/// - Container padding: 2px, creates pill-shaped background
///
/// See also: [ACUITabView], [IndexedStack], [ACUIBottomNavigationBar]
class ACUITabBar extends StatelessWidget {
  const ACUITabBar({
    required this.tabs,
    required this.currentIndex,
    required this.onTabSelected,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
    super.key,
  });

  final List<String> tabs;
  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? unselectedColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? theme.surfaceColor;
    final effectiveSelectedColor = selectedColor ?? theme.primaryColor;
    final effectiveUnselectedColor =
        unselectedColor ?? theme.textSecondaryColor;

    return Container(
      padding: const EdgeInsets.all(ACUISpacing.xxs),
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = index == currentIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTabSelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: ACUISpacing.md,
                  vertical: ACUISpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? effectiveSelectedColor
                      : const Color(0x00000000),
                  borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
                ),
                child: Center(
                  child: Text(
                    tabs[index],
                    style: ACUITextStyles.labelLarge.copyWith(
                      color: isSelected
                          ? theme.surfaceColor
                          : effectiveUnselectedColor,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
