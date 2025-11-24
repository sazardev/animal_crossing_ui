import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';

/// Animation styles for your loading widgets.
enum ACUILoadingStyle {
  /// Classic spinning arc
  spinner,

  /// Three dots bouncing (thinking animation)
  dots,

  /// Typing text animation
  typing,

  /// Letters falling like leaves
  fallingLetters,

  /// Pulsing leaf icon
  leaf,

  /// Bouncing bells (currency)
  bells,
}

/// Loading animations that feel right at home on your island.
///
/// ## What it does
///
/// Displays animated loading indicators with six distinct styles inspired by Animal
/// Crossing. Each style has custom animation timing and visual flair. Use these to
/// indicate async operations, data fetching, or processing states.
///
/// ## Contract
///
/// - **style**: Animation style from ACUILoadingStyle enum (defaults to spinner)
/// - **size**: Overall size of the loading indicator in logical pixels (defaults to 40.0)
/// - **color**: Primary color for the animation (defaults to theme primary color)
/// - **strokeWidth**: Line thickness for spinner style (defaults to 4.0)
/// - **text**: Optional text to display with typing/fallingLetters styles
///
/// Animation durations:
/// - spinner: 1200ms
/// - dots: 1400ms
/// - typing: 2000ms
/// - fallingLetters: 2500ms
/// - leaf: 1000ms
/// - bells: 1600ms
///
/// All animations loop infinitely via AnimationController.repeat()
///
/// ## Quick start
///
/// ```dart
/// // Default spinner
/// ACUILoadingSpinner()
///
/// // Bouncing dots
/// ACUILoadingSpinner(
///   style: ACUILoadingStyle.dots,
///   size: 48,
/// )
///
/// // Typing animation with custom text
/// ACUILoadingSpinner(
///   style: ACUILoadingStyle.typing,
///   text: 'Loading your profile...',
///   color: theme.textSecondaryColor,
/// )
///
/// // Large spinner for full-screen loading
/// Center(
///   child: ACUILoadingSpinner(
///     style: ACUILoadingStyle.spinner,
///     size: 64,
///     strokeWidth: 6,
///   ),
/// )
///
/// // Themed bells animation
/// ACUILoadingSpinner(
///   style: ACUILoadingStyle.bells,
///   color: Color(0xFFFFD700), // Gold color for bells
///   size: 56,
/// )
/// ```
///
/// ## Developer tips
///
/// **Performance**: Each spinner uses SingleTickerProviderStateMixin with one
/// AnimationController. Dispose happens automatically. Avoid rendering dozens
/// of spinners simultaneously.
///
/// **Choosing styles**:
/// - `spinner`: Fast, professional, good default
/// - `dots`: Playful, compact, great for inline loading
/// - `typing`: Best with text prop, feels conversational
/// - `fallingLetters`: Whimsical, needs text prop
/// - `leaf`: Nature theme, pulsing animation
/// - `bells`: Game-specific, fun for currency/shop contexts
///
/// **Centering**: Spinners don't expand to fill space. Wrap in Center:
/// ```dart
/// Center(child: ACUILoadingSpinner())
/// ```
///
/// **Accessibility**: Loading states need semantic announcements:
/// ```dart
/// Semantics(
///   label: 'Loading content',
///   child: ACUILoadingSpinner(),
/// )
/// ```
///
/// **Custom colors**: Match your theme or context:
/// ```dart
/// // Success state
/// ACUILoadingSpinner(color: theme.successColor)
///
/// // Error retry
/// ACUILoadingSpinner(color: theme.errorColor)
/// ```
///
/// **Sizing**: Size prop controls overall dimensions. For dots, each dot is
/// size/4. For spinner, size is circle diameter.
///
/// ## Common patterns
///
/// **Full-screen loading overlay**:
/// ```dart
/// if (isLoading)
///   Container(
///     color: Colors.black54,
///     child: Center(
///       child: ACUICard(
///         child: Padding(
///           padding: EdgeInsets.all(ACUISpacing.xl),
///           child: Column(
///             mainAxisSize: MainAxisSize.min,
///             children: [
///               ACUILoadingSpinner(size: 48),
///               SizedBox(height: ACUISpacing.md),
///               Text('Loading...', style: ACUITextStyles.bodyLarge),
///             ],
///           ),
///         ),
///       ),
///     ),
///   )
/// ```
///
/// **Inline button loading state**:
/// ```dart
/// ACUIButton(
///   label: isLoading ? '' : 'Submit',
///   onPressed: isLoading ? null : handleSubmit,
///   leading: isLoading
///     ? ACUILoadingSpinner(
///         size: 20,
///         color: theme.surfaceColor,
///       )
///     : null,
/// )
/// ```
///
/// **List loading more items**:
/// ```dart
/// ListView.builder(
///   itemCount: items.length + (isLoadingMore ? 1 : 0),
///   itemBuilder: (context, index) {
///     if (index == items.length) {
///       return Padding(
///         padding: EdgeInsets.all(ACUISpacing.lg),
///         child: Center(
///           child: ACUILoadingSpinner(
///             style: ACUILoadingStyle.dots,
///             size: 32,
///           ),
///         ),
///       );
///     }
///     return ACUIListTile(...);
///   },
/// )
/// ```
///
/// **Conditional content loading**:
/// ```dart
/// FutureBuilder<Data>(
///   future: fetchData(),
///   builder: (context, snapshot) {
///     if (snapshot.connectionState == ConnectionState.waiting) {
///       return Center(
///         child: ACUILoadingSpinner(
///           style: ACUILoadingStyle.spinner,
///         ),
///       );
///     }
///
///     if (snapshot.hasError) {
///       return ErrorWidget(snapshot.error);
///     }
///
///     return DataView(data: snapshot.data!);
///   },
/// )
/// ```
///
/// **Pull-to-refresh indicator**:
/// ```dart
/// RefreshIndicator(
///   onRefresh: () async {
///     await fetchNewData();
///   },
///   child: ListView(...),
///   // Or custom indicator:
///   displacement: 40,
///   child: Column(
///     children: [
///       if (isRefreshing)
///         ACUILoadingSpinner(
///           style: ACUILoadingStyle.leaf,
///           size: 36,
///         ),
///       Expanded(child: ListView(...)),
///     ],
///   ),
/// )
/// ```
///
/// **Themed loading for specific contexts**:
/// ```dart
/// // Shop/currency context
/// ACUILoadingSpinner(
///   style: ACUILoadingStyle.bells,
///   color: Color(0xFFFFD700),
/// )
///
/// // Chat/messaging context
/// ACUILoadingSpinner(
///   style: ACUILoadingStyle.typing,
///   text: '${user.name} is typing...',
/// )
///
/// // Nature/outdoor theme
/// ACUILoadingSpinner(
///   style: ACUILoadingStyle.leaf,
///   color: Colors.green.shade600,
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUICard**: Loading state inside cards
/// - **ACUIButton**: Inline loading in buttons
/// - **ACUIDialog**: Loading dialogs for async actions
/// - **FutureBuilder/StreamBuilder**: Async data loading states
///
/// ## Platform notes
///
/// - Uses CustomPaint for spinner style (performant vector drawing)
/// - Dots/bells use Transform.translate for smooth animation
/// - All animations use SingleTickerProviderStateMixin (one controller)
/// - No platform-specific behavior - works identically everywhere
/// - Animations use easeInOut curves for natural motion
///
/// See also: [ACUIButton], [ACUIDialog], [FutureBuilder], [StreamBuilder]
class ACUILoadingSpinner extends StatefulWidget {
  const ACUILoadingSpinner({
    this.style = ACUILoadingStyle.spinner,
    this.size = 40.0,
    this.color,
    this.text,
    this.strokeWidth = 4.0,
    super.key,
  });

  final ACUILoadingStyle style;
  final double size;
  final Color? color;
  final String? text;
  final double strokeWidth;

  @override
  State<ACUILoadingSpinner> createState() => _ACUILoadingSpinnerState();
}

class _ACUILoadingSpinnerState extends State<ACUILoadingSpinner>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: _getDurationForStyle(widget.style),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Duration _getDurationForStyle(ACUILoadingStyle style) {
    switch (style) {
      case ACUILoadingStyle.spinner:
        return const Duration(milliseconds: 1200);
      case ACUILoadingStyle.dots:
        return const Duration(milliseconds: 1400);
      case ACUILoadingStyle.typing:
        return const Duration(milliseconds: 2000);
      case ACUILoadingStyle.fallingLetters:
        return const Duration(milliseconds: 2500);
      case ACUILoadingStyle.leaf:
        return const Duration(milliseconds: 1000);
      case ACUILoadingStyle.bells:
        return const Duration(milliseconds: 1600);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final color = widget.color ?? theme.primaryColor;

    switch (widget.style) {
      case ACUILoadingStyle.spinner:
        return _buildSpinner(color);
      case ACUILoadingStyle.dots:
        return _buildDots(color);
      case ACUILoadingStyle.typing:
        return _buildTyping(color);
      case ACUILoadingStyle.fallingLetters:
        return _buildFallingLetters(color);
      case ACUILoadingStyle.leaf:
        return _buildLeaf(color);
      case ACUILoadingStyle.bells:
        return _buildBells(color);
    }
  }

  Widget _buildSpinner(Color color) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _LoadingSpinnerPainter(
              progress: _controller.value,
              color: color,
              strokeWidth: widget.strokeWidth,
            ),
          );
        },
      ),
    );
  }

  Widget _buildDots(Color color) {
    return SizedBox(
      height: widget.size / 2,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final delay = index * 0.2;
              final progress = (_controller.value + delay) % 1.0;
              final offset = math.sin(progress * math.pi * 2) * widget.size / 4;

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: widget.size / 8),
                child: Transform.translate(
                  offset: Offset(0, -offset.abs()),
                  child: Container(
                    width: widget.size / 4,
                    height: widget.size / 4,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }

  Widget _buildTyping(Color color) {
    final text = widget.text ?? 'Loading...';
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final visibleLength = (text.length * _controller.value).floor();
        final displayText = text.substring(0, visibleLength);
        final showCursor = (_controller.value * 10).floor() % 2 == 0;

        return Text(
          '$displayText${showCursor ? '|' : ''}',
          style: ACUITextStyles.bodyLarge.copyWith(color: color),
        );
      },
    );
  }

  Widget _buildFallingLetters(Color color) {
    final text = widget.text ?? 'Loading';
    return SizedBox(
      height: widget.size * 1.5,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(text.length, (index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final delay = index * 0.1;
              final progress = (_controller.value + delay) % 1.0;
              final yOffset = math.sin(progress * math.pi) * widget.size;
              final opacity = 1.0 - (progress * 0.5);

              return Transform.translate(
                offset: Offset(0, yOffset),
                child: Opacity(
                  opacity: opacity.clamp(0.3, 1.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Text(
                      text[index],
                      style: ACUITextStyles.headlineMedium.copyWith(
                        color: color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }

  Widget _buildLeaf(Color color) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final scale = 1.0 + (math.sin(_controller.value * math.pi * 2) * 0.2);
        final rotation = math.sin(_controller.value * math.pi * 2) * 0.1;

        return Transform.scale(
          scale: scale,
          child: Transform.rotate(
            angle: rotation,
            child: SizedBox(
              width: widget.size,
              height: widget.size,
              child: CustomPaint(painter: _LeafPainter(color: color)),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBells(Color color) {
    return SizedBox(
      height: widget.size * 1.2,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final delay = index * 0.15;
              final progress = (_controller.value + delay) % 1.0;
              final bounce =
                  (math.sin(progress * math.pi * 2) * widget.size / 3).abs();

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: widget.size / 12),
                child: Transform.translate(
                  offset: Offset(0, -bounce),
                  child: CustomPaint(
                    size: Size(widget.size / 2.5, widget.size / 2.5),
                    painter: _BellPainter(color: color),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}

class _LoadingSpinnerPainter extends CustomPainter {
  _LoadingSpinnerPainter({
    required this.progress,
    required this.color,
    required this.strokeWidth,
  });

  final double progress;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Draw rotating arc
    final startAngle = progress * 2 * math.pi;
    const sweepAngle = math.pi * 1.5;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_LoadingSpinnerPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _LeafPainter extends CustomPainter {
  _LeafPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final center = Offset(size.width / 2, size.height / 2);

    // Draw a leaf shape
    path.moveTo(center.dx, size.height * 0.1);
    path.quadraticBezierTo(
      size.width * 0.8,
      size.height * 0.3,
      center.dx,
      size.height * 0.9,
    );
    path.quadraticBezierTo(
      size.width * 0.2,
      size.height * 0.3,
      center.dx,
      size.height * 0.1,
    );

    canvas.drawPath(path, paint);

    // Draw leaf vein
    final veinPaint = Paint()
      ..color = color.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawLine(
      Offset(center.dx, size.height * 0.15),
      Offset(center.dx, size.height * 0.85),
      veinPaint,
    );
  }

  @override
  bool shouldRepaint(_LeafPainter oldDelegate) => false;
}

class _BellPainter extends CustomPainter {
  _BellPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Draw bell body (rounded rectangle)
    final bellRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.2,
        size.height * 0.1,
        size.width * 0.6,
        size.height * 0.6,
      ),
      Radius.circular(size.width * 0.15),
    );
    canvas.drawRRect(bellRect, paint);

    // Draw bell bottom (small rectangle)
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.35,
        size.height * 0.65,
        size.width * 0.3,
        size.height * 0.15,
      ),
      paint,
    );

    // Draw shine effect
    final shinePaint = Paint()
      ..color = color.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width * 0.6, size.height * 0.3),
      size.width * 0.1,
      shinePaint,
    );
  }

  @override
  bool shouldRepaint(_BellPainter oldDelegate) => false;
}
