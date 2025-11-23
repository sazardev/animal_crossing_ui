import 'package:flutter/widgets.dart';
import '../../theme/acui_spacing.dart';

/// A list view widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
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
