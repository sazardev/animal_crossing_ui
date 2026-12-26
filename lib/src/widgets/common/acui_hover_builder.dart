import 'package:flutter/widgets.dart';

import '../../feedback/acui_sound_scope.dart';

/// Reusable hover-state builder that centralizes [MouseRegion] boilerplate.
///
/// Keeps interaction state local to the hoverable subtree instead of
/// duplicating `_hovered` fields in every component.
class ACUIHoverBuilder extends StatefulWidget {
  const ACUIHoverBuilder({
    required this.builder,
    this.cursor = SystemMouseCursors.click,
    this.enabled = true,
    this.onHoverChanged,
    super.key,
  });

  final Widget Function(BuildContext context, bool hovered) builder;
  final MouseCursor cursor;
  final bool enabled;
  final ValueChanged<bool>? onHoverChanged;

  @override
  State<ACUIHoverBuilder> createState() => _ACUIHoverBuilderState();
}

class _ACUIHoverBuilderState extends State<ACUIHoverBuilder> {
  bool _hovered = false;

  void _setHovered(bool value) {
    if (_hovered == value) return;
    setState(() => _hovered = value);
    if (value && widget.enabled) ACUISounds.hover(context);
    widget.onHoverChanged?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.enabled ? widget.cursor : SystemMouseCursors.basic,
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: widget.builder(context, _hovered),
    );
  }
}
