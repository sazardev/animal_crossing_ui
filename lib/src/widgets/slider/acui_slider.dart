import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A slider widget with Animal Crossing style - rounded track and thumb.
/// Does not use Material or Cupertino dependencies.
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
    this.trackHeight = 4.0,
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

  @override
  State<ACUISlider> createState() => _ACUISliderState();
}

class _ACUISliderState extends State<ACUISlider> {
  void _handleDragUpdate(
    DragUpdateDetails details,
    BoxConstraints constraints,
  ) {
    if (widget.onChanged == null) return;

    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final localPosition = renderBox.globalToLocal(details.globalPosition);
    final clampedX = localPosition.dx.clamp(0.0, constraints.maxWidth);
    final percent = clampedX / constraints.maxWidth;
    final newValue = widget.min + (widget.max - widget.min) * percent;

    widget.onChanged!(newValue.clamp(widget.min, widget.max));
  }

  void _handleTap(TapUpDetails details, BoxConstraints constraints) {
    if (widget.onChanged == null) return;

    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final localPosition = renderBox.globalToLocal(details.globalPosition);
    final clampedX = localPosition.dx.clamp(0.0, constraints.maxWidth);
    final percent = clampedX / constraints.maxWidth;
    final newValue = widget.min + (widget.max - widget.min) * percent;

    widget.onChanged!(newValue.clamp(widget.min, widget.max));
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveActiveColor = widget.activeColor ?? theme.primaryColor;
    final effectiveInactiveColor = widget.inactiveColor ?? theme.borderColor;
    final effectiveThumbColor = widget.thumbColor ?? theme.surfaceColor;

    final percent = ((widget.value - widget.min) / (widget.max - widget.min))
        .clamp(0.0, 1.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onHorizontalDragUpdate: (details) =>
              _handleDragUpdate(details, constraints),
          onTapUp: (details) => _handleTap(details, constraints),
          child: SizedBox(
            height: widget.thumbSize,
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                // Track
                Positioned.fill(
                  child: Center(
                    child: Container(
                      height: widget.trackHeight,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          widget.trackHeight / 2,
                        ),
                        color: effectiveInactiveColor,
                      ),
                    ),
                  ),
                ),
                // Active track
                Positioned.fill(
                  child: Center(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: percent,
                        child: Container(
                          height: widget.trackHeight,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              widget.trackHeight / 2,
                            ),
                            color: effectiveActiveColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Thumb
                Positioned(
                  left: (constraints.maxWidth - widget.thumbSize) * percent,
                  child: Container(
                    width: widget.thumbSize,
                    height: widget.thumbSize,
                    decoration: BoxDecoration(
                      color: effectiveThumbColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
