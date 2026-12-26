import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_reference_tokens.dart';

/// An Animal Island slider: outlined cream pill track with a mint gradient
/// fill and a flat cream thumb carrying a 2.5px border and a pixel-stacked
/// 3px bottom shadow. Supports mouse drag, tap-to-seek, keyboard arrows and
/// screen-reader increase/decrease actions.
class ACUISlider extends StatefulWidget {
  const ACUISlider({
    required this.value,
    required this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    this.activeColor,
    this.inactiveColor,
    this.thumbColor,
    this.thumbSize = 24.0,
    this.trackHeight = 10.0,
    this.semanticLabel,
    super.key,
  });

  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? thumbColor;
  final double thumbSize;
  final double trackHeight;
  final String? semanticLabel;

  @override
  State<ACUISlider> createState() => _ACUISliderState();
}

class _ACUISliderState extends State<ACUISlider> {
  bool _dragging = false;
  bool _hovered = false;
  bool _focused = false;

  bool get _enabled => widget.onChanged != null;

  void _emit(double next) {
    if (!_enabled) return;
    widget.onChanged!(next.clamp(widget.min, widget.max));
  }

  void _updateFromPosition(Offset globalPosition, double width) {
    if (!_enabled || width <= 0) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    final local = renderBox.globalToLocal(globalPosition);
    final travel = math.max(1.0, width - widget.thumbSize);
    final percent = ((local.dx - widget.thumbSize / 2) / travel).clamp(
      0.0,
      1.0,
    );
    _emit(widget.min + (widget.max - widget.min) * percent);
  }

  void _stepBy(double fraction) {
    if (!_enabled) return;
    final range = widget.max - widget.min;
    _emit(widget.value + range * fraction);
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent || !_enabled) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.arrowUp) {
      _stepBy(0.05);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowDown) {
      _stepBy(-0.05);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.home) {
      _emit(widget.min);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.end) {
      _emit(widget.max);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final enabled = _enabled;
    final activeColor = widget.activeColor ?? theme.primaryColor;
    final trackFill = widget.inactiveColor ?? theme.backgroundColor;
    final trackBorder = widget.inactiveColor != null
        ? Color.lerp(widget.inactiveColor, const Color(0xFF000000), 0.15)!
        : ACUIColors.cardPatternBorder;
    final thumbColor = widget.thumbColor ?? theme.contentColor;
    final range = (widget.max - widget.min).abs() < 1e-9
        ? 1.0
        : widget.max - widget.min;
    final percent = ((widget.value - widget.min) / range).clamp(0.0, 1.0);
    final trackHeight = widget.trackHeight;
    final thumbSize = widget.thumbSize;
    final visualHeight = thumbSize + 5;
    final hitHeight = math.max(visualHeight, 44.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 240.0;
        final travel = math.max(0.0, width - thumbSize);
        return Semantics(
          slider: true,
          enabled: enabled,
          label: widget.semanticLabel,
          value: '${(percent * 100).round()}%',
          increasedValue:
              '${(((percent + 0.05).clamp(0.0, 1.0)) * 100).round()}%',
          decreasedValue:
              '${(((percent - 0.05).clamp(0.0, 1.0)) * 100).round()}%',
          onIncrease: enabled ? () => _stepBy(0.05) : null,
          onDecrease: enabled ? () => _stepBy(-0.05) : null,
          child: Focus(
            canRequestFocus: enabled,
            onFocusChange: (focused) => setState(() => _focused = focused),
            onKeyEvent: _handleKey,
            child: MouseRegion(
              cursor: enabled
                  ? SystemMouseCursors.click
                  : SystemMouseCursors.forbidden,
              onEnter: (_) {
                setState(() => _hovered = true);
                if (enabled) ACUISounds.hover(context);
              },
              onExit: (_) => setState(() {
                _hovered = false;
                _dragging = false;
              }),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: enabled
                    ? (details) =>
                          _updateFromPosition(details.globalPosition, width)
                    : null,
                onTapUp: enabled
                    ? (_) => ACUISounds.play(context, ACUISound.select)
                    : null,
                onHorizontalDragStart: enabled
                    ? (details) {
                        setState(() => _dragging = true);
                        _updateFromPosition(details.globalPosition, width);
                      }
                    : null,
                onHorizontalDragUpdate: enabled
                    ? (details) =>
                          _updateFromPosition(details.globalPosition, width)
                    : null,
                onHorizontalDragEnd: enabled
                    ? (_) {
                        setState(() => _dragging = false);
                        ACUISounds.play(context, ACUISound.select);
                      }
                    : null,
                onHorizontalDragCancel: enabled
                    ? () => setState(() => _dragging = false)
                    : null,
                child: Opacity(
                  opacity: enabled ? 1 : 0.5,
                  child: SizedBox(
                    height: hitHeight,
                    width: width,
                    child: Center(
                      child: SizedBox(
                        height: visualHeight,
                        width: width,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              left: 0,
                              right: 0,
                              top: (visualHeight - trackHeight) / 2,
                              height: trackHeight,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: trackFill,
                                  borderRadius: BorderRadius.circular(
                                    trackHeight / 2,
                                  ),
                                  border: Border.all(
                                    color: trackBorder,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 0,
                              top: (visualHeight - trackHeight) / 2 + 2,
                              height: (trackHeight - 4).clamp(
                                0.0,
                                double.infinity,
                              ),
                              width: (thumbSize / 2 + travel * percent).clamp(
                                0.0,
                                width,
                              ),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    trackHeight / 2,
                                  ),
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color.lerp(
                                        activeColor,
                                        ACUIReferenceColors.white,
                                        0.2,
                                      )!,
                                      activeColor,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (_focused && enabled)
                              AnimatedPositioned(
                                duration: _dragging
                                    ? Duration.zero
                                    : ACUIAnimations.fast,
                                curve: ACUIAnimations.standard,
                                left: travel * percent - 3,
                                top: 2 - 3,
                                width: thumbSize + 6,
                                height: thumbSize + 6,
                                child: IgnorePointer(
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: theme.focusColor,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            AnimatedPositioned(
                              duration: _dragging
                                  ? Duration.zero
                                  : ACUIAnimations.fast,
                              curve: ACUIAnimations.standard,
                              left: travel * percent,
                              top: 2,
                              width: thumbSize,
                              height: thumbSize,
                              child: AnimatedScale(
                                duration: ACUIAnimations.fast,
                                curve: ACUIAnimations.standard,
                                scale: _dragging
                                    ? 0.94
                                    : (_hovered ? 1.06 : 1.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: thumbColor,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: theme.borderColor,
                                      width: 2.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: theme.shadowColor,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
