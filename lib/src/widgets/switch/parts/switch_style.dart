part of '../acui_switch.dart';

/// Layout metrics resolved from the switch size.
class _SwitchMetrics {
  const _SwitchMetrics({
    required this.isSmall,
    required this.handleSize,
    required this.handleInset,
    required this.handleTop,
  });

  final bool isSmall;
  final double handleSize;
  final double handleInset;
  final double handleTop;

  factory _SwitchMetrics.resolve(ACUISwitch widget) {
    final isSmall = widget.height <= 22;
    final handleSize = isSmall ? 14.0 : widget.height - 7.0;
    return _SwitchMetrics(
      isSmall: isSmall,
      handleSize: handleSize,
      // Distance from the outer border-box edge to the handle (border 2.5px +
      // the reference 2px / 1px inner offset).
      handleInset: isSmall ? 3.5 : 4.5,
      handleTop: (widget.height - handleSize) / 2,
    );
  }
}

/// Resolved colors and positions for the switch track and handle.
class _SwitchVisuals {
  const _SwitchVisuals({
    required this.trackColor,
    required this.borderColor,
    required this.handleBorder,
    required this.handleColor,
    required this.handleLeft,
    required this.shadowTint,
  });

  final Color trackColor;
  final Color borderColor;
  final Color handleBorder;
  final Color handleColor;
  final double handleLeft;
  final Color shadowTint;
}

class _SwitchStyleResolver {
  const _SwitchStyleResolver({
    required this.theme,
    required this.widget,
    required this.metrics,
    required this.hovered,
    required this.enabled,
  });

  final ACUIThemeData theme;
  final ACUISwitch widget;
  final _SwitchMetrics metrics;
  final bool hovered;
  final bool enabled;

  _SwitchVisuals resolve() {
    final value = widget.value;
    final activeFill = widget.activeColor ?? ACUIReferenceColors.switchOn;
    final activeBorder =
        widget.activeBorderColor ??
        (widget.activeColor != null
            ? acuiDarken(widget.activeColor!, 0.20)
            : ACUIColors.success);
    final inactiveFill = widget.inactiveColor ?? ACUIReferenceColors.switchOff;
    final inactiveBorder =
        widget.inactiveBorderColor ??
        (hovered ? ACUIColors.borderHover : ACUIColors.border);

    final trackColor = value
        ? (hovered ? ACUIReferenceColors.switchOnHover : activeFill)
        : inactiveFill;
    final borderColor = value
        ? (hovered ? ACUIColors.successActive : activeBorder)
        : inactiveBorder;
    final handleBorder = value ? activeBorder : ACUIColors.border;
    final handleColor = widget.thumbColor ?? theme.contentColor;
    final handleLeft = value
        ? widget.width - metrics.handleSize - metrics.handleInset
        : metrics.handleInset;
    final shadowTint = value
        ? ACUIColors.shadowSwitchOn.withValues(alpha: 0.20)
        : ACUIReferenceColors.switchTrackShadow.withValues(alpha: 0.15);

    return _SwitchVisuals(
      trackColor: trackColor,
      borderColor: borderColor,
      handleBorder: handleBorder,
      handleColor: handleColor,
      handleLeft: handleLeft,
      shadowTint: shadowTint,
    );
  }
}
