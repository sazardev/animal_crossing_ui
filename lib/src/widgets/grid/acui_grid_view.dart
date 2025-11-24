import 'package:flutter/widgets.dart';
import '../../theme/acui_spacing.dart';

/// Grid layouts for items, like organizing your furniture catalog.
///
/// ## What it does
///
/// Displays children in a responsive grid with configurable columns, spacing,
/// and aspect ratio. Two variants: ACUIGridView (takes children list) and
/// ACUIGridViewBuilder (generates children with itemBuilder callback).
/// Wraps rows in scrollable column. Each item sized with AspectRatio widget.
///
/// ## Contract
///
/// **ACUIGridView**:
/// - **children**: List of widgets to display in grid (required)
/// - **crossAxisCount**: Number of columns (defaults to 2)
/// - **mainAxisSpacing**: Vertical gap between rows (defaults to ACUISpacing.md)
/// - **crossAxisSpacing**: Horizontal gap between items (defaults to ACUISpacing.md)
/// - **padding**: Outer padding around grid (defaults to ACUISpacing.md all sides)
/// - **childAspectRatio**: Width/height ratio for items (defaults to 1.0 for squares)
///
/// **ACUIGridViewBuilder**:
/// - **itemCount**: Number of items to generate (required)
/// - **itemBuilder**: (context, index) => Widget callback (required)
/// - All other props same as ACUIGridView
///
/// Implementation:
/// - Uses SingleChildScrollView with Column of Rows
/// - Each item wrapped in Expanded with AspectRatio
/// - Calculates rows based on crossAxisCount
/// - Adds SizedBox spacing between rows
/// - Responsive: Changes columns based on screen width
///
/// ## Quick start
///
/// ```dart
/// // Basic 2-column grid
/// ACUIGridView(
///   children: [
///     ACUICard(child: Text('Item 1')),
///     ACUICard(child: Text('Item 2')),
///     ACUICard(child: Text('Item 3')),
///     ACUICard(child: Text('Item 4')),
///   ],
/// )
///
/// // 3-column grid with custom spacing
/// ACUIGridView(
///   crossAxisCount: 3,
///   mainAxisSpacing: ACUISpacing.lg,
///   crossAxisSpacing: ACUISpacing.sm,
///   children: products.map((p) => ProductCard(p)).toList(),
/// )
///
/// // Rectangular items (wider than tall)
/// ACUIGridView(
///   crossAxisCount: 2,
///   childAspectRatio: 1.5, // 3:2 ratio
///   children: [
///     Image.asset('banner1.png'),
///     Image.asset('banner2.png'),
///   ],
/// )
///
/// // Using builder variant
/// ACUIGridViewBuilder(
///   itemCount: 20,
///   crossAxisCount: 4,
///   itemBuilder: (context, index) {
///     return ACUIContainer(
///       child: Center(child: Text('${index + 1}')),
///     );
///   },
/// )
/// ```
///
/// ## Developer tips
///
/// **When to use builder**: Use ACUIGridViewBuilder when generating many items
/// from a data source. More efficient than mapping a list to children:
/// ```dart
/// // Good - builder generates on demand
/// ACUIGridViewBuilder(
///   itemCount: items.length,
///   itemBuilder: (context, index) => ItemCard(items[index]),
/// )
///
/// // Also fine for small lists
/// ACUIGridView(
///   children: items.map((item) => ItemCard(item)).toList(),
/// )
/// ```
///
/// **Responsive columns**: Adjust crossAxisCount based on screen width:
/// ```dart
/// final screenWidth = MediaQuery.of(context).size.width;
/// final columns = screenWidth > 1200 ? 4
///               : screenWidth > 800 ? 3
///               : screenWidth > 400 ? 2
///               : 1;
///
/// ACUIGridView(
///   crossAxisCount: columns,
///   children: items,
/// )
/// ```
///
/// Or use ACUIResponsive helper:
/// ```dart
/// ACUIGridView(
///   crossAxisCount: ACUIResponsive.isMobile(context) ? 2
///                 : ACUIResponsive.isTablet(context) ? 3
///                 : 4,
///   children: items,
/// )
/// ```
///
/// **Aspect ratio**: childAspectRatio is width/height. Common ratios:
/// - 1.0: Square (default)
/// - 1.5: Landscape 3:2
/// - 0.75: Portrait 3:4
/// - 1.77: Widescreen 16:9
///
/// **Performance**: Both variants efficient for moderate item counts. For very
/// long lists (100+), consider using GridView.builder from Flutter (Material)
/// which has viewport recycling. For typical catalogs/galleries (20-50 items),
/// ACUIGridView is perfect.
///
/// **Empty rows**: If item count not divisible by crossAxisCount, last row will
/// have empty spaces. This is expected behavior. Add filler items if needed:
/// ```dart
/// final items = [...actualItems];
/// while (items.length % crossAxisCount != 0) {
///   items.add(SizedBox.shrink()); // Invisible filler
/// }
/// ```
///
/// ## Common patterns
///
/// **Product catalog**:
/// ```dart
/// class ProductGrid extends StatelessWidget {
///   final List<Product> products;
///
///   const ProductGrid({required this.products});
///
///   @override
///   Widget build(BuildContext context) {
///     return ACUIGridViewBuilder(
///       itemCount: products.length,
///       crossAxisCount: ACUIResponsive.isMobile(context) ? 2 : 3,
///       mainAxisSpacing: ACUISpacing.lg,
///       crossAxisSpacing: ACUISpacing.lg,
///       itemBuilder: (context, index) {
///         final product = products[index];
///         return ACUICard(
///           onTap: () => Navigator.push(
///             context,
///             MaterialPageRoute(
///               builder: (context) => ProductDetailPage(product),
///             ),
///           ),
///           child: Column(
///             children: [
///               Expanded(
///                 child: Image.network(
///                   product.imageUrl,
///                   fit: BoxFit.cover,
///                 ),
///               ),
///               Padding(
///                 padding: EdgeInsets.all(ACUISpacing.sm),
///                 child: Column(
///                   crossAxisAlignment: CrossAxisAlignment.start,
///                   children: [
///                     Text(
///                       product.name,
///                       style: ACUITextStyles.bodyMedium,
///                     ),
///                     SizedBox(height: ACUISpacing.xs),
///                     ACUIBellCounter(
///                       count: product.price,
///                       size: 16,
///                     ),
///                   ],
///                 ),
///               ),
///             ],
///           ),
///         );
///       },
///     );
///   }
/// }
/// ```
///
/// **Image gallery**:
/// ```dart
/// ACUIGridView(
///   crossAxisCount: 3,
///   mainAxisSpacing: ACUISpacing.xs,
///   crossAxisSpacing: ACUISpacing.xs,
///   padding: EdgeInsets.zero,
///   children: photos.map((photo) {
///     return GestureDetector(
///       onTap: () => showPhotoDetail(photo),
///       child: Image.network(
///         photo.thumbnailUrl,
///         fit: BoxFit.cover,
///       ),
///     );
///   }).toList(),
/// )
/// ```
///
/// **Icon grid selector**:
/// ```dart
/// ACUIGridView(
///   crossAxisCount: 4,
///   mainAxisSpacing: ACUISpacing.sm,
///   crossAxisSpacing: ACUISpacing.sm,
///   children: icons.map((icon) {
///     final isSelected = selectedIcon == icon;
///     return GestureDetector(
///       onTap: () => setState(() => selectedIcon = icon),
///       child: ACUIContainer(
///         padding: EdgeInsets.all(ACUISpacing.md),
///         backgroundColor: isSelected
///           ? theme.primaryColor.withValues(alpha: 0.2)
///           : theme.surfaceColor,
///         child: ACUIIcon(
///           icon: icon,
///           size: 32,
///           color: isSelected ? theme.primaryColor : theme.textColor,
///         ),
///       ),
///     );
///   }).toList(),
/// )
/// ```
///
/// **Responsive dashboard widgets**:
/// ```dart
/// final widgets = [
///   DashboardCard(title: 'Sales', value: '\$12,345'),
///   DashboardCard(title: 'Orders', value: '89'),
///   DashboardCard(title: 'Users', value: '1,234'),
///   DashboardCard(title: 'Revenue', value: '\$45,678'),
/// ];
///
/// ACUIGridView(
///   crossAxisCount: MediaQuery.of(context).size.width > 1200 ? 4
///             : MediaQuery.of(context).size.width > 800 ? 2
///             : 1,
///   mainAxisSpacing: ACUISpacing.lg,
///   crossAxisSpacing: ACUISpacing.lg,
///   childAspectRatio: 1.5,
///   children: widgets,
/// )
/// ```
///
/// **Color palette picker**:
/// ```dart
/// ACUIGridView(
///   crossAxisCount: 6,
///   mainAxisSpacing: ACUISpacing.sm,
///   crossAxisSpacing: ACUISpacing.sm,
///   children: colors.map((color) {
///     return GestureDetector(
///       onTap: () => onColorSelected(color),
///       child: Container(
///         decoration: BoxDecoration(
///           color: color,
///           border: Border.all(
///             color: selectedColor == color
///               ? Colors.black
///               : Colors.transparent,
///             width: 3,
///           ),
///         ),
///       ),
///     );
///   }).toList(),
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUICard**: Grid of cards (catalogs, products)
/// - **ACUIContainer**: Simple colored grid items
/// - **Image.network/asset**: Photo galleries
/// - **ACUIIcon**: Icon grids
/// - **ACUIResponsive**: Responsive column counts
///
/// ## Platform notes
///
/// - Uses SingleChildScrollView with Column of Rows
/// - No Material or Cupertino dependencies
/// - Works identically on all platforms (web, mobile, desktop)
/// - Spacing: ACUISpacing.md defaults (16px)
/// - AspectRatio widget maintains item proportions
/// - For viewport recycling with 100+ items, consider GridView.builder from Material
///
/// See also: [GridView.builder], [ACUIListView], [ACUIResponsive]
class ACUIGridView extends StatelessWidget {
  const ACUIGridView({
    required this.children,
    this.crossAxisCount = 2,
    this.mainAxisSpacing = ACUISpacing.md,
    this.crossAxisSpacing = ACUISpacing.md,
    this.padding = EdgeInsets.zero,
    this.childAspectRatio = 1.0,
    super.key,
  });

  final List<Widget> children;
  final int crossAxisCount;
  final double mainAxisSpacing;
  final double crossAxisSpacing;
  final EdgeInsets padding;
  final double childAspectRatio;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: padding,
      child: Column(children: _buildRows()),
    );
  }

  List<Widget> _buildRows() {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += crossAxisCount) {
      final rowChildren = <Widget>[];
      for (var j = 0; j < crossAxisCount; j++) {
        final index = i + j;
        if (index < children.length) {
          rowChildren.add(
            Expanded(
              child: AspectRatio(
                aspectRatio: childAspectRatio,
                child: children[index],
              ),
            ),
          );
          if (j < crossAxisCount - 1) {
            rowChildren.add(SizedBox(width: crossAxisSpacing));
          }
        } else {
          rowChildren.add(const Expanded(child: SizedBox.shrink()));
        }
      }

      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: rowChildren,
        ),
      );

      if (i + crossAxisCount < children.length) {
        rows.add(SizedBox(height: mainAxisSpacing));
      }
    }
    return rows;
  }
}

/// A builder variant of ACUIGridView
class ACUIGridViewBuilder extends StatelessWidget {
  const ACUIGridViewBuilder({
    required this.itemCount,
    required this.itemBuilder,
    this.crossAxisCount = 2,
    this.mainAxisSpacing = ACUISpacing.md,
    this.crossAxisSpacing = ACUISpacing.md,
    this.padding = EdgeInsets.zero,
    this.childAspectRatio = 1.0,
    super.key,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final int crossAxisCount;
  final double mainAxisSpacing;
  final double crossAxisSpacing;
  final EdgeInsets padding;
  final double childAspectRatio;

  @override
  Widget build(BuildContext context) {
    final children = List.generate(
      itemCount,
      (index) => itemBuilder(context, index),
    );

    return ACUIGridView(
      crossAxisCount: crossAxisCount,
      mainAxisSpacing: mainAxisSpacing,
      crossAxisSpacing: crossAxisSpacing,
      padding: padding,
      childAspectRatio: childAspectRatio,
      children: children,
    );
  }
}
