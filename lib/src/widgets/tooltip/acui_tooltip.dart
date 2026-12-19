import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_painters.dart';
import '../../utils/acui_shadows.dart';

part 'parts/tooltip_bubble.dart';
part 'parts/tooltip_placement.dart';

/// Tooltip placement relative to the child.
enum ACUITooltipPlacement { top, bottom, left, right }

/// Animal Island tooltip bubble.
///
/// Renders a cream bubble with 16px corners, a 2px warm border, soft elevation
/// shadow and matching arrow. Set [island] for the organic blob variant.
/// Appears after [waitDuration] on hover and renders in the overlay.
class ACUITooltip extends StatefulWidget {
  const ACUITooltip({
    required this.message,
    required this.child,
    this.backgroundColor,
    this.textColor,
    this.waitDuration = const Duration(milliseconds: 500),
    this.placement = ACUITooltipPlacement.top,
    this.bordered = true,
    this.island = false,
    this.maxWidth = 240,
    super.key,
  });

  final String message;
  final Widget child;
  final Color? backgroundColor;
  final Color? textColor;
  final Duration waitDuration;
  final ACUITooltipPlacement placement;
  final bool bordered;
  final bool island;
  final double maxWidth;

  @override
  State<ACUITooltip> createState() => _ACUITooltipState();
}

class _ACUITooltipState extends State<ACUITooltip>
    with SingleTickerProviderStateMixin {
  final LayerLink _link = LayerLink();
  final OverlayPortalController _portal = OverlayPortalController();
  late final AnimationController _animation = AnimationController(
    vsync: this,
    duration: ACUIAnimations.normal,
  );
  Timer? _showTimer;
  Timer? _hideTimer;
  bool _visible = false;

  @override
  void dispose() {
    _showTimer?.cancel();
    _hideTimer?.cancel();
    _animation.dispose();
    super.dispose();
  }

  void _scheduleShow() {
    _hideTimer?.cancel();
    if (_visible) return;
    _showTimer?.cancel();
    _showTimer = Timer(widget.waitDuration, _show);
  }

  void _show() {
    if (!mounted || _visible) return;
    setState(() => _visible = true);
    _portal.show();
    _animation.forward(from: 0);
  }

  void _hide() {
    _showTimer?.cancel();
    if (!_visible) return;
    unawaited(
      _animation.reverse().whenComplete(() {
        if (!mounted) return;
        setState(() => _visible = false);
        _portal.hide();
      }),
    );
  }

  void _onExit() {
    _showTimer?.cancel();
    _hide();
  }

  void _toggleOnTap() {
    if (_visible) {
      _hide();
      return;
    }
    _show();
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(milliseconds: 2200), _hide);
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final geometry = _TooltipGeometry.resolve(widget.placement);
    final background =
        widget.backgroundColor ??
        (widget.island
            ? theme.contentColor
            : ACUIReferenceColors.tooltipBackground);
    final foreground = widget.textColor ?? theme.bodyTextColor;

    return Semantics(
      tooltip: widget.message,
      child: CompositedTransformTarget(
        link: _link,
        child: MouseRegion(
          onEnter: (_) => _scheduleShow(),
          onExit: (_) => _onExit(),
          child: GestureDetector(
            behavior: HitTestBehavior.deferToChild,
            onTap: _toggleOnTap,
            onLongPress: _toggleOnTap,
            child: OverlayPortal(
              controller: _portal,
              overlayChildBuilder: (context) {
                return ExcludeSemantics(
                  child: Stack(
                    children: [
                      IgnorePointer(
                        child: CompositedTransformFollower(
                          link: _link,
                          showWhenUnlinked: false,
                          targetAnchor: geometry.targetAnchor,
                          followerAnchor: geometry.followerAnchor,
                          offset: geometry.followerOffset,
                          child: _TooltipBubble(
                            animation: _animation,
                            geometry: geometry,
                            message: widget.message,
                            background: background,
                            foreground: foreground,
                            borderColor: theme.borderColor,
                            bordered: widget.bordered,
                            island: widget.island,
                            maxWidth: widget.maxWidth,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
