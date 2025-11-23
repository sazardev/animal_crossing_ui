import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A slider like adjusting the volume on your island speaker.
///
/// ACUISlider provides continuous value selection by dragging a thumb along
/// a track. Perfect for volume controls, brightness settings, or any numeric
/// range selection.
///
/// ## What it does
///
/// Displays a horizontal track with a draggable circular thumb. The active
/// portion of the track (left of thumb) shows in the primary color. Supports
/// tap-to-jump and smooth dragging.
///
/// ## Contract
///
/// **Required:**
/// - `value`: Current value (must be between min and max)
/// - `onChanged`: Callback with new value when dragged/tapped
///
/// **Optional:**
/// - `min`: Minimum value (default: 0.0)
/// - `max`: Maximum value (default: 1.0)
/// - `activeColor`: Left portion color (default: theme primary)
/// - `inactiveColor`: Right portion color (default: theme border color)
/// - `thumbColor`: Thumb circle color (default: theme surface/white)
/// - `thumbSize`: Thumb diameter in pixels (default: 24)
/// - `trackHeight`: Track thickness in pixels (default: 4)
///
/// **Behavior:**
/// - Dragging thumb updates value continuously
/// - Tapping track jumps thumb to that position
/// - Value automatically clamped to min/max range
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic slider (0.0 to 1.0)
/// double _volume = 0.5;
/// ACUISlider(
///   value: _volume,
///   onChanged: (val) => setState(() => _volume = val),
/// )
///
/// // Custom range
/// double _brightness = 50;
/// ACUISlider(
///   value: _brightness,
///   min: 0,
///   max: 100,
///   onChanged: (val) => setState(() => _brightness = val),
/// )
///
/// // With label
/// Column(
///   children: [
///     Row(
///       mainAxisAlignment: MainAxisAlignment.spaceBetween,
///       children: [
///         Text('Volume'),
///         Text('${(_volume * 100).round()}%'),
///       ],
///     ),
///     SizedBox(height: 8),
///     ACUISlider(
///       value: _volume,
///       onChanged: (val) => setState(() => _volume = val),
///     ),
///   ],
/// )
///
/// // Custom styling
/// ACUISlider(
///   value: _value,
///   onChanged: _onChange,
///   activeColor: ACUIColors.leafGreen,
///   thumbSize: 28,
///   trackHeight: 6,
/// )
///
/// // Disabled
/// ACUISlider(
///   value: 0.7,
///   onChanged: null, // Null disables
/// )
/// ```
///
/// ## Developer tips
///
/// **Display value:** Show the current value alongside the slider:
/// ```dart
/// Row(
///   children: [
///     Expanded(
///       child: ACUISlider(
///         value: _temperature,
///         min: 60,
///         max: 80,
///         onChanged: (val) => setState(() => _temperature = val),
///       ),
///     ),
///     SizedBox(width: 16),
///     Text('${_temperature.round()}°F'),
///   ],
/// )
/// ```
///
/// **Integer values:** Round to get whole numbers:
/// ```dart
/// int _count = 5;
/// ACUISlider(
///   value: _count.toDouble(),
///   min: 1,
///   max: 10,
///   onChanged: (val) => setState(() => _count = val.round()),
/// )
/// ```
///
/// **Discrete steps:** Use onChangeEnd for fewer updates:
/// ```dart
/// ACUISlider(
///   value: _rating,
///   min: 1,
///   max: 5,
///   onChanged: (val) {
///     // Visual feedback only
///     setState(() => _rating = val);
///   },
///   onChangeEnd: (val) {
///     // Final value rounded to nearest integer
///     setState(() => _rating = val.round().toDouble());
///     _saveRating(_rating.round());
///   },
/// )
/// ```
///
/// **Performance:** Dragging calls onChanged frequently. For expensive operations,
/// debounce or use onChangeEnd:
/// ```dart
/// Timer? _debounce;
///
/// ACUISlider(
///   value: _volume,
///   onChanged: (val) {
///     setState(() => _volume = val);
///     _debounce?.cancel();
///     _debounce = Timer(Duration(milliseconds: 300), () {
///       _applyVolumeChange(val);
///     });
///   },
/// )
/// ```
///
/// **Accessibility:** Consider adding semantic labels:
/// ```dart
/// Semantics(
///   label: 'Volume slider',
///   value: '${(_volume * 100).round()} percent',
///   child: ACUISlider(value: _volume, onChanged: _onChange),
/// )
/// ```
///
/// ## Common patterns
///
/// **Settings control:**
/// ```dart
/// ACUICard(
///   child: Column(
///     children: [
///       _buildSliderRow('Volume', _volume, 0, 1, (val) => setState(() => _volume = val)),
///       Divider(),
///       _buildSliderRow('Brightness', _brightness, 0, 100, (val) => setState(() => _brightness = val)),
///     ],
///   ),
/// )
///
/// Widget _buildSliderRow(String label, double value, double min, double max, ValueChanged<double> onChanged) {
///   return Padding(
///     padding: EdgeInsets.all(16),
///     child: Column(
///       crossAxisAlignment: CrossAxisAlignment.start,
///       children: [
///         Row(
///           mainAxisAlignment: MainAxisAlignment.spaceBetween,
///           children: [
///             Text(label, style: ACUITextStyles.bodyLarge),
///             Text(value.round().toString()),
///           ],
///         ),
///         SizedBox(height: 8),
///         ACUISlider(
///           value: value,
///           min: min,
///           max: max,
///           onChanged: onChanged,
///         ),
///       ],
///     ),
///   );
/// }
/// ```
///
/// **Range with min/max labels:**
/// ```dart
/// Column(
///   children: [
///     Text('Price Range'),
///     SizedBox(height: 8),
///     Row(
///       children: [
///         Text('\$0'),
///         Expanded(
///           child: Padding(
///             padding: EdgeInsets.symmetric(horizontal: 16),
///             child: ACUISlider(
///               value: _maxPrice,
///               min: 0,
///               max: 500,
///               onChanged: (val) => setState(() => _maxPrice = val),
///             ),
///           ),
///         ),
///         Text('\$500'),
///       ],
///     ),
///     Text('Up to \$${_maxPrice.round()}'),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUICard`: Group sliders in settings cards
/// - `ACUITextField`: Combine for precise value entry
/// - `ACUIScaffold`: Build settings screens
///
/// ## Platform notes
///
/// - **Mobile:** Works with touch - consider larger thumb (28-32px) for easier dragging
/// - **Desktop:** Mouse drag works smoothly
/// - **All platforms:** Tap-to-jump supported everywhere
///
/// See also: ACUISwitch for on/off toggles, ACUICheckbox for boolean values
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
