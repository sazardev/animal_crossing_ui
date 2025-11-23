import 'package:flutter/widgets.dart';

/// Content container for tab views, preserves state across tab switches.
///
/// ## What it does
///
/// Displays one child at a time based on currentIndex. Uses IndexedStack to
/// preserve state of all children even when not visible. Perfect companion to
/// ACUITabBar - shows corresponding content for selected tab. All children
/// remain in widget tree, maintaining scroll positions, form input, etc.
///
/// ## Contract
///
/// - **children**: List of widgets (one per tab, required)
/// - **currentIndex**: Index of widget to display (required)
///
/// Implementation:
/// - Uses IndexedStack widget (displays single child, keeps others in tree)
/// - Clamps currentIndex to valid range (0 to children.length - 1)
/// - State preservation: All children stay mounted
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
///           tabs: ['Tab 1', 'Tab 2', 'Tab 3'],
///           currentIndex: _currentIndex,
///           onTabSelected: (index) {
///             setState(() => _currentIndex = index);
///           },
///         ),
///         Expanded(
///           child: ACUITabView(
///             currentIndex: _currentIndex,
///             children: [
///               FirstTabContent(),
///               SecondTabContent(),
///               ThirdTabContent(),
///             ],
///           ),
///         ),
///       ],
///     );
///   }
/// }
/// ```
///
/// ## Developer tips
///
/// **State preservation**: IndexedStack keeps all children mounted, preserving:
/// - Scroll positions
/// - Form input values
/// - Local state
/// - Animation states
///
/// This is the key benefit over PageView or just swapping widgets.
///
/// **Memory consideration**: Since all children stay in memory, avoid using
/// ACUITabView with very heavy children (large images, videos). For memory-
/// sensitive cases, use conditional rendering instead:
/// ```dart
/// // Memory-efficient alternative for heavy content
/// Widget build(BuildContext context) {
///   switch (currentIndex) {
///     case 0: return HeavyVideoPage();
///     case 1: return HeavyGalleryPage();
///     default: return Container();
///   }
/// }
/// ```
///
/// **With ACUITabBar**: Always sync currentIndex between both:
/// ```dart
/// int _currentIndex = 0;
///
/// Column(
///   children: [
///     ACUITabBar(
///       tabs: ['A', 'B', 'C'],
///       currentIndex: _currentIndex,
///       onTabSelected: (i) => setState(() => _currentIndex = i),
///     ),
///     ACUITabView(
///       currentIndex: _currentIndex,  // Same variable
///       children: [PageA(), PageB(), PageC()],
///     ),
///   ],
/// )
/// ```
///
/// **Index clamping**: currentIndex is clamped to valid range, so passing
/// invalid index won't crash (defaults to 0 or last valid index).
///
/// **Expanded/Flexible**: Usually wrap in Expanded when used in Column/Row:
/// ```dart
/// Column(
///   children: [
///     ACUITabBar(...),
///     Expanded(
///       child: ACUITabView(...),  // Takes remaining space
///     ),
///   ],
/// )
/// ```
///
/// **Tab count mismatch**: Ensure children.length matches tabs.length in
/// ACUITabBar. Mismatches can cause index errors or unexpected behavior.
///
/// ## Common patterns
///
/// **Full tabbed interface**:
/// ```dart
/// class TabbedInterface extends StatefulWidget {
///   @override
///   State<TabbedInterface> createState() => _TabbedInterfaceState();
/// }
///
/// class _TabbedInterfaceState extends State<TabbedInterface> {
///   int _currentIndex = 0;
///
///   @override
///   Widget build(BuildContext context) {
///     return ACUIScaffold(
///       appBar: ACUIAppBar(title: Text('My App')),
///       body: Column(
///         children: [
///           Padding(
///             padding: EdgeInsets.all(ACUISpacing.md),
///             child: ACUITabBar(
///               tabs: ['Feed', 'Discover', 'Profile'],
///               currentIndex: _currentIndex,
///               onTabSelected: (index) {
///                 setState(() => _currentIndex = index);
///               },
///             ),
///           ),
///           Expanded(
///             child: ACUITabView(
///               currentIndex: _currentIndex,
///               children: [
///                 FeedPage(),      // Keeps scroll position when switching
///                 DiscoverPage(),  // Form input preserved
///                 ProfilePage(),   // State maintained
///               ],
///             ),
///           ),
///         ],
///       ),
///     );
///   }
/// }
/// ```
///
/// **Filtered list with tabs**:
/// ```dart
/// class FilteredList extends StatefulWidget {
///   @override
///   State<FilteredList> createState() => _FilteredListState();
/// }
///
/// class _FilteredListState extends State<FilteredList> {
///   int _filterIndex = 0;
///
///   @override
///   Widget build(BuildContext context) {
///     return Column(
///       children: [
///         ACUITabBar(
///           tabs: ['All', 'Active', 'Completed'],
///           currentIndex: _filterIndex,
///           onTabSelected: (index) {
///             setState(() => _filterIndex = index);
///           },
///         ),
///         Expanded(
///           child: ACUITabView(
///             currentIndex: _filterIndex,
///             children: [
///               AllItemsList(),        // Each maintains scroll
///               ActiveItemsList(),
///               CompletedItemsList(),
///             ],
///           ),
///         ),
///       ],
///     );
///   }
/// }
/// ```
///
/// **Settings with categories**:
/// ```dart
/// ACUITabView(
///   currentIndex: categoryIndex,
///   children: [
///     SingleChildScrollView(
///       child: GeneralSettings(),  // Form state preserved
///     ),
///     SingleChildScrollView(
///       child: AccountSettings(),  // Input values kept
///     ),
///     SingleChildScrollView(
///       child: PrivacySettings(),  // Switch states maintained
///     ),
///   ],
/// )
/// ```
///
/// **Dashboard with views**:
/// ```dart
/// class Dashboard extends StatefulWidget {
///   @override
///   State<Dashboard> createState() => _DashboardState();
/// }
///
/// class _DashboardState extends State<Dashboard> {
///   int _viewIndex = 0;
///
///   @override
///   Widget build(BuildContext context) {
///     return Column(
///       children: [
///         ACUITabBar(
///           tabs: ['Overview', 'Analytics', 'Reports'],
///           currentIndex: _viewIndex,
///           onTabSelected: (index) {
///             setState(() => _viewIndex = index);
///           },
///         ),
///         Expanded(
///           child: ACUITabView(
///             currentIndex: _viewIndex,
///             children: [
///               OverviewDashboard(),   // Charts maintain state
///               AnalyticsDashboard(),  // Filters preserved
///               ReportsDashboard(),    // Date ranges kept
///             ],
///           ),
///         ),
///       ],
///     );
///   }
/// }
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUITabBar**: Tab selector (always use together)
/// - **Expanded**: Take remaining vertical space
/// - **Column**: Vertical layout with tabs above content
/// - **SingleChildScrollView**: Wrap scrollable content children
///
/// ## Platform notes
///
/// - Uses IndexedStack (single child visible, all mounted)
/// - No animations between tabs (instant switch)
/// - State preservation automatic
/// - Clamps index to valid range
/// - No Material or Cupertino dependencies
/// - Works identically on all platforms
/// - Memory: All children stay in tree (good for state, consider for heavy content)
///
/// See also: [IndexedStack], [ACUITabBar], [PageView]
class ACUITabView extends StatelessWidget {
  const ACUITabView({
    required this.children,
    required this.currentIndex,
    super.key,
  });

  final List<Widget> children;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return IndexedStack(
      index: currentIndex.clamp(0, children.length - 1),
      children: children,
    );
  }
}
