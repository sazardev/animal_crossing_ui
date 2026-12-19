part of '../acui_tooltip.dart';

/// Anchor/offset geometry for a tooltip placement.
class _TooltipGeometry {
  const _TooltipGeometry({
    required this.targetAnchor,
    required this.followerAnchor,
    required this.followerOffset,
    required this.slideBegin,
    required this.arrowAlignment,
    required this.arrowOffset,
  });

  final Alignment targetAnchor;
  final Alignment followerAnchor;
  final Offset followerOffset;
  final Offset slideBegin;
  final Alignment arrowAlignment;
  final Offset arrowOffset;

  factory _TooltipGeometry.resolve(ACUITooltipPlacement placement) {
    switch (placement) {
      case ACUITooltipPlacement.top:
        return const _TooltipGeometry(
          targetAnchor: Alignment.topCenter,
          followerAnchor: Alignment.bottomCenter,
          followerOffset: Offset(0, -10),
          slideBegin: Offset(0, 0.15),
          arrowAlignment: Alignment.bottomCenter,
          arrowOffset: Offset(0, 4),
        );
      case ACUITooltipPlacement.bottom:
        return const _TooltipGeometry(
          targetAnchor: Alignment.bottomCenter,
          followerAnchor: Alignment.topCenter,
          followerOffset: Offset(0, 10),
          slideBegin: Offset(0, -0.15),
          arrowAlignment: Alignment.topCenter,
          arrowOffset: Offset(0, -4),
        );
      case ACUITooltipPlacement.left:
        return const _TooltipGeometry(
          targetAnchor: Alignment.centerLeft,
          followerAnchor: Alignment.centerRight,
          followerOffset: Offset(-10, 0),
          slideBegin: Offset(0.15, 0),
          arrowAlignment: Alignment.centerRight,
          arrowOffset: Offset(4, 0),
        );
      case ACUITooltipPlacement.right:
        return const _TooltipGeometry(
          targetAnchor: Alignment.centerRight,
          followerAnchor: Alignment.centerLeft,
          followerOffset: Offset(10, 0),
          slideBegin: Offset(-0.15, 0),
          arrowAlignment: Alignment.centerLeft,
          arrowOffset: Offset(-4, 0),
        );
    }
  }
}
