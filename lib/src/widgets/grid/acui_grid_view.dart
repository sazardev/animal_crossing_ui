import 'package:flutter/widgets.dart';
import '../../theme/acui_spacing.dart';

/// A grid view widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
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
