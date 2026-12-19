import 'package:flutter/widgets.dart';

import '../../theme/acui_motion.dart';

/// Displays the page for [currentIndex] while gently fading and lifting the
/// content in (4px slide, 250ms) whenever the active tab changes. Uses an
/// [IndexedStack] so all tabs keep their state.
class ACUITabView extends StatefulWidget {
  const ACUITabView({
    required this.children,
    required this.currentIndex,
    super.key,
  });

  final List<Widget> children;
  final int currentIndex;

  @override
  State<ACUITabView> createState() => _ACUITabViewState();
}

class _ACUITabViewState extends State<ACUITabView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: ACUIAnimations.normal,
    value: 1,
  );

  @override
  void didUpdateWidget(ACUITabView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(
      parent: _controller,
      curve: ACUIAnimations.standard,
    );
    final index = widget.children.isEmpty
        ? 0
        : widget.currentIndex.clamp(0, widget.children.length - 1);
    return FadeTransition(
      opacity: Tween<double>(begin: 0.35, end: 1).animate(curved),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.015),
          end: Offset.zero,
        ).animate(curved),
        child: IndexedStack(index: index, children: widget.children),
      ),
    );
  }
}
