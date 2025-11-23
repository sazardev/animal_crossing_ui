import 'package:flutter/widgets.dart';

/// A tab view widget with Animal Crossing style.
/// Does not use Material or Cupertino dependencies.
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
