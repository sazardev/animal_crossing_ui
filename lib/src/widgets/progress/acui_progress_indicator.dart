import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// Circular progress indicators spinning like a loading leaf.
///
/// ## What it does
///
/// Displays a circular progress ring with CustomPaint. Supports both determinate
/// (specific progress arc) and indeterminate (rotating spinner) modes. The arc
/// draws clockwise from top, filling the circle as progress increases.
///
/// ## Contract
///
/// - **value**: Progress value 0.0 to 1.0 (null for indeterminate spinner)
/// - **color**: Arc/spinner color (defaults to theme primary color)
/// - **backgroundColor**: Circle track color (defaults to border color at 30% opacity)
/// - **strokeWidth**: Line thickness in logical pixels (defaults to 4.0)
/// - **size**: Circle diameter in logical pixels (defaults to 40.0)
///
/// Visual specs:
/// - Arc starts at top (-π/2 radians) and sweeps clockwise
/// - Indeterminate: 270° arc rotates continuously (1500ms per rotation)
/// - Uses CustomPaint with _CircularProgressPainter
/// - Animation: SingleTickerProviderStateMixin for rotation
///
/// ## Quick start
///
/// ```dart
/// // Determinate progress (75%)
/// ACUIProgressIndicator(
///   value: 0.75,
/// )
///
/// // Indeterminate spinner
/// ACUIProgressIndicator()
///
/// // Custom styling
/// ACUIProgressIndicator(
///   value: progress,
///   color: theme.successColor,
///   strokeWidth: 6,
///   size: 64,
/// )
///
/// // Thick spinner
/// ACUIProgressIndicator(
///   strokeWidth: 8,
///   size: 80,
/// )
/// ```
///
/// ## Developer tips
///
/// **Determinate vs indeterminate**: Pass value for known progress, omit for spinner:
/// ```dart
/// // Known progress
/// ACUIProgressIndicator(value: downloadProgress)
///
/// // Unknown progress (spinner)
/// ACUIProgressIndicator()
/// ```
///
/// **Performance**: Indeterminate mode uses AnimationController with repeat().
/// Each indicator has its own controller. Safe for multiple instances but avoid
/// rendering dozens simultaneously.
///
/// **Sizing**: size prop controls both width and height (always square). Stroke
/// draws inside the circle boundary.
///
/// **Accessibility**: Add semantic labels for progress:
/// ```dart
/// Semantics(
///   label: 'Loading progress: ${(progress * 100).toInt()}%',
///   child: ACUIProgressIndicator(value: progress),
/// )
/// ```
///
/// **CustomPaint**: The _CircularProgressPainter draws arcs using Canvas.drawArc.
/// Efficient for rendering but recalculates on every animation frame when indeterminate.
///
/// ## Common patterns
///
/// **Centered loading state**:
/// ```dart
/// Center(
///   child: Column(
///     mainAxisSize: MainAxisSize.min,
///     children: [
///       ACUIProgressIndicator(size: 64),
///       SizedBox(height: ACUISpacing.md),
///       Text('Loading...', style: ACUITextStyles.bodyLarge),
///     ],
///   ),
/// )
/// ```
///
/// **File upload with circular progress**:
/// ```dart
/// Stack(
///   alignment: Alignment.center,
///   children: [
///     ACUIProgressIndicator(
///       value: uploadProgress,
///       size: 80,
///       strokeWidth: 6,
///     ),
///     Column(
///       mainAxisSize: MainAxisSize.min,
///       children: [
///         Icon(Icons.upload, size: 32),
///         SizedBox(height: 4),
///         Text('${(uploadProgress * 100).toInt()}%'),
///       ],
///     ),
///   ],
/// )
/// ```
///
/// **Button with loading state**:
/// ```dart
/// ACUIButton(
///   label: isLoading ? '' : 'Submit',
///   onPressed: isLoading ? null : handleSubmit,
///   leading: isLoading
///     ? ACUIProgressIndicator(
///         size: 20,
///         strokeWidth: 3,
///         color: theme.surfaceColor,
///       )
///     : null,
/// )
/// ```
///
/// **Multi-task progress**:
/// ```dart
/// Row(
///   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
///   children: tasks.map((task) {
///     return Column(
///       mainAxisSize: MainAxisSize.min,
///       children: [
///         ACUIProgressIndicator(
///           value: task.progress,
///           color: task.isComplete ? theme.successColor : theme.primaryColor,
///           size: 48,
///         ),
///         SizedBox(height: ACUISpacing.xs),
///         Text(task.name, style: ACUITextStyles.labelSmall),
///       ],
///     );
///   }).toList(),
/// )
/// ```
///
/// **Refresh indicator**:
/// ```dart
/// Column(
///   children: [
///     if (isRefreshing)
///       Padding(
///         padding: EdgeInsets.all(ACUISpacing.md),
///         child: ACUIProgressIndicator(size: 32),
///       ),
///     Expanded(
///       child: ListView(...),
///     ),
///   ],
/// )
/// ```
///
/// **Timer countdown**:
/// ```dart
/// Stack(
///   alignment: Alignment.center,
///   children: [
///     ACUIProgressIndicator(
///       value: remainingTime / totalTime,
///       size: 100,
///       strokeWidth: 8,
///       color: remainingTime < 10 ? theme.errorColor : theme.primaryColor,
///     ),
///     Text(
///       '$remainingTime',
///       style: ACUITextStyles.displayMedium,
///     ),
///   ],
/// )
/// ```
///
/// **Avatar loading placeholder**:
/// ```dart
/// Stack(
///   alignment: Alignment.center,
///   children: [
///     if (isLoadingAvatar)
///       ACUIProgressIndicator(
///         size: 40,
///         color: theme.primaryColor.withValues(alpha: 0.5),
///       )
///     else
///       ACUIAvatar(
///         radius: 20,
///         image: NetworkImage(user.avatarUrl),
///       ),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **Center**: Full-screen loading states
/// - **Stack**: Overlay on content or with text/icons
/// - **ACUIButton**: Loading buttons
/// - **Column/Row**: Multiple indicators
///
/// ## Platform notes
///
/// - Uses CustomPaint with _CircularProgressPainter for drawing
/// - AnimationController requires vsync (SingleTickerProviderStateMixin)
/// - Canvas.drawArc for arc rendering (efficient vector graphics)
/// - No platform-specific behavior
/// - Works identically everywhere
/// - Rotation uses AnimationBuilder for smooth 60fps animation
///
/// See also: [ACUILinearProgress], [ACUILoadingSpinner]
class ACUIProgressIndicator extends StatefulWidget {
  const ACUIProgressIndicator({
    this.value,
    this.color,
    this.backgroundColor,
    this.strokeWidth = 4.0,
    this.size = 40.0,
    super.key,
  });

  final double? value;
  final Color? color;
  final Color? backgroundColor;
  final double strokeWidth;
  final double size;

  @override
  State<ACUIProgressIndicator> createState() => _ACUIProgressIndicatorState();
}

class _ACUIProgressIndicatorState extends State<ACUIProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    if (widget.value == null) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(ACUIProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value == null && !_controller.isAnimating) {
      _controller.repeat();
    } else if (widget.value != null && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveColor = widget.color ?? theme.primaryColor;
    final effectiveBackgroundColor =
        widget.backgroundColor ?? theme.borderColor.withValues(alpha: 0.3);

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: CustomPaint(
        painter: _CircularProgressPainter(
          progress: widget.value,
          color: effectiveColor,
          backgroundColor: effectiveBackgroundColor,
          strokeWidth: widget.strokeWidth,
          animation: _controller,
        ),
      ),
    );
  }
}

class _CircularProgressPainter extends CustomPainter {
  _CircularProgressPainter({
    required this.progress,
    required this.color,
    required this.backgroundColor,
    required this.strokeWidth,
    required this.animation,
  }) : super(repaint: animation);

  final double? progress;
  final Color color;
  final Color backgroundColor;
  final double strokeWidth;
  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sweepAngle = progress != null
        ? 2 * math.pi * progress!
        : 2 * math.pi * 0.75;

    final startAngle = progress != null
        ? -math.pi / 2
        : -math.pi / 2 + (2 * math.pi * animation.value);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
