import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_palette.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';
import '../../theme/acui_spacing.dart';

/// Currency display with animated counting, just like Tom Nook's shop register.
///
/// ## What it does
///
/// Displays a formatted bell count (Animal Crossing currency) with optional bell
/// icon and smooth counting animation. Numbers animate from previous value to new
/// value with easeOutCubic curve. Automatically formats with comma separators.
///
/// ## Contract
///
/// - **amount**: The bell count to display (required, integer)
/// - **animated**: Whether to animate count changes (defaults to true)
/// - **showIcon**: Whether to show bell icon before amount (defaults to true)
/// - **duration**: Animation duration for count changes (defaults to 1000ms)
/// - **color**: Bell icon and text color (defaults to theme warning color - gold)
/// - **backgroundColor**: Container background (defaults to surface color at 50% opacity)
/// - **padding**: Inner padding (defaults to ACUISpacing.md all sides)
///
/// Visual specs:
/// - Border radius: ACUIBorderRadius.lg
/// - Number formatting: Comma-separated (e.g., "1,234,567")
/// - Animation curve: Curves.easeOutCubic
/// - Icon size: Determined by _BellIcon painter (referenced in code)
///
/// State management:
/// - Uses SingleTickerProviderStateMixin for animation
/// - Tracks previous amount for smooth transitions
/// - AnimationController automatically resets and forwards on amount changes
///
/// ## Quick start
///
/// ```dart
/// // Basic bell counter
/// ACUIBellCounter(amount: 45000)
///
/// // Without icon
/// ACUIBellCounter(
///   amount: 120000,
///   showIcon: false,
/// )
///
/// // Fast animation
/// ACUIBellCounter(
///   amount: bellsEarned,
///   duration: Duration(milliseconds: 500),
/// )
///
/// // Custom colors (for different currency types)
/// ACUIBellCounter(
///   amount: nookMiles,
///   color: Colors.green,
///   backgroundColor: Colors.green.withValues(alpha: 0.1),
/// )
///
/// // No animation (instant updates)
/// ACUIBellCounter(
///   amount: currentBells,
///   animated: false,
/// )
/// ```
///
/// ## Developer tips
///
/// **Performance**: AnimationController with Tween is efficient. Safe to use
/// multiple counters simultaneously. Animation disposes automatically.
///
/// **Number formatting**: The _formatBells method uses regex to add comma
/// separators. Works for all integer sizes but doesn't handle decimals.
///
/// **Animation trigger**: didUpdateWidget checks if amount changed and
/// automatically animates. No manual reset needed:
/// ```dart
/// // This triggers animation automatically
/// setState(() => bells += earnedAmount);
/// ```
///
/// **Accessibility**: AnimationBuilder outputs changing text rapidly. Add semantic
/// label for screen readers:
/// ```dart
/// Semantics(
///   label: 'Balance: ${_formatBells(amount)} bells',
///   child: ACUIBellCounter(amount: amount),
/// )
/// ```
///
/// **Icon**: Bell icon is drawn with CustomPaint via _BellIcon painter class
/// (implementation lower in file). Not an image or font icon.
///
/// **Large numbers**: Comma formatting works for any size, but very large numbers
/// (billions+) may need abbreviated display:
/// ```dart
/// String formatLargeAmount(int amount) {
///   if (amount >= 1000000) {
///     return '${(amount / 1000000).toStringAsFixed(1)}M';
///   } else if (amount >= 1000) {
///     return '${(amount / 1000).toStringAsFixed(1)}K';
///   }
///   return amount.toString();
/// }
/// ```
///
/// ## Common patterns
///
/// **Currency display in shop**:
/// ```dart
/// ACUIAppBar(
///   title: 'Nook Shopping',
///   actions: [
///     Padding(
///       padding: EdgeInsets.only(right: ACUISpacing.md),
///       child: ACUIBellCounter(
///         amount: userBells,
///         padding: EdgeInsets.symmetric(
///           horizontal: ACUISpacing.md,
///           vertical: ACUISpacing.sm,
///         ),
///       ),
///     ),
///   ],
/// )
/// ```
///
/// **Transaction result**:
/// ```dart
/// ACUIDialog(
///   title: 'Purchase Complete!',
///   content: Column(
///     mainAxisSize: MainAxisSize.min,
///     children: [
///       Text('Item purchased successfully'),
///       SizedBox(height: ACUISpacing.md),
///       Text('Remaining balance:', style: ACUITextStyles.labelMedium),
///       SizedBox(height: ACUISpacing.sm),
///       ACUIBellCounter(
///         amount: remainingBells,
///         duration: Duration(milliseconds: 1500),
///       ),
///     ],
///   ),
/// )
/// ```
///
/// **Earnings animation**:
/// ```dart
/// // Show bells earned with animation
/// void completeFishing() async {
///   final earned = calculateEarnings();
///
///   setState(() {
///     totalBells += earned;
///     showEarningsOverlay = true;
///   });
///
///   await Future.delayed(Duration(seconds: 2));
///   setState(() => showEarningsOverlay = false);
/// }
///
/// if (showEarningsOverlay)
///   Center(
///     child: ACUICard(
///       child: Padding(
///         padding: EdgeInsets.all(ACUISpacing.lg),
///         child: Column(
///           mainAxisSize: MainAxisSize.min,
///           children: [
///             Text('You caught a fish!', style: ACUITextStyles.titleLarge),
///             SizedBox(height: ACUISpacing.md),
///             Text('Earned:', style: ACUITextStyles.bodyMedium),
///             ACUIBellCounter(amount: earnedAmount),
///           ],
///         ),
///       ),
///     ),
///   )
/// ```
///
/// **Multiple currency types**:
/// ```dart
/// Row(
///   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
///   children: [
///     Column(
///       children: [
///         Text('Bells', style: ACUITextStyles.labelMedium),
///         ACUIBellCounter(
///           amount: bells,
///           color: Color(0xFFFFD700), // Gold
///         ),
///       ],
///     ),
///     Column(
///       children: [
///         Text('Nook Miles', style: ACUITextStyles.labelMedium),
///         ACUIBellCounter(
///           amount: nookMiles,
///           color: Colors.teal,
///           showIcon: false, // Different icon needed
///         ),
///       ],
///     ),
///   ],
/// )
/// ```
///
/// **Compact inline display**:
/// ```dart
/// ACUIListTile(
///   leading: Icon(Icons.shopping_bag),
///   title: Text(item.name),
///   trailing: ACUIBellCounter(
///     amount: item.price,
///     padding: EdgeInsets.symmetric(
///       horizontal: ACUISpacing.sm,
///       vertical: ACUISpacing.xxs,
///     ),
///     animated: false, // No animation in list
///   ),
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUIAppBar**: Currency display in app header
/// - **ACUICard**: Transaction receipts and summaries
/// - **ACUIDialog**: Purchase confirmations and results
/// - **ACUIListTile**: Item prices in shop lists
///
/// ## Platform notes
///
/// - AnimationController requires vsync (provided by SingleTickerProviderStateMixin)
/// - CustomPaint used for bell icon (performant vector drawing)
/// - No platform-specific rendering - looks identical everywhere
/// - `Tween<double>` for smooth interpolation between values
/// - Number formatting uses Dart's RegExp (no platform dependencies)
///
/// See also: [ACUIStarRating], [ACUICard], [AnimationController]
class ACUIBellCounter extends StatefulWidget {
  const ACUIBellCounter({
    required this.amount,
    this.animated = true,
    this.showIcon = true,
    this.duration = const Duration(milliseconds: 1000),
    this.color,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(ACUISpacing.md),
    super.key,
  });

  final int amount;
  final bool animated;
  final bool showIcon;
  final Duration duration;
  final Color? color;
  final Color? backgroundColor;
  final EdgeInsets padding;

  @override
  State<ACUIBellCounter> createState() => _ACUIBellCounterState();
}

class _ACUIBellCounterState extends State<ACUIBellCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  int _previousAmount = 0;

  @override
  void initState() {
    super.initState();
    _previousAmount = widget.animated ? 0 : widget.amount;
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _animation =
        Tween<double>(
          begin: 0,
          end: widget.amount.toDouble(),
        ).animate(
          CurvedAnimation(parent: _controller, curve: ACUIAnimations.standard),
        );

    if (widget.animated) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(ACUIBellCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.amount != widget.amount) {
      ACUISounds.play(context, ACUISound.bell);
      if (widget.animated) {
        _previousAmount = oldWidget.amount;
        _animation =
            Tween<double>(
              begin: _previousAmount.toDouble(),
              end: widget.amount.toDouble(),
            ).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
            );
        _controller.reset();
        _controller.forward();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _formatBells(int amount) {
    return amount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final iconColor = widget.color ?? ACUIIslandColor.appYellow.solid;
    final textColor = widget.color ?? ACUIReferenceColors.bellInk;
    final effectiveBackgroundColor =
        widget.backgroundColor ?? theme.contentColor;
    final formatted = _formatBells(widget.amount);

    return Semantics(
      container: true,
      label: '$formatted Bells',
      child: ExcludeSemantics(
        child: Container(
          padding: widget.padding,
          decoration: BoxDecoration(
            color: effectiveBackgroundColor,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.card),
            border: Border.all(color: theme.borderLightColor, width: 2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.showIcon) ...[
                CustomPaint(
                  size: const Size(24, 24),
                  painter: _BellIconPainter(color: iconColor),
                ),
                const SizedBox(width: ACUISpacing.sm),
              ],
              AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  final currentValue = widget.animated
                      ? _animation.value.round()
                      : widget.amount;
                  return Text(
                    _formatBells(currentValue),
                    style: ACUITextStyles.headlineMedium.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.4,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BellIconPainter extends CustomPainter {
  _BellIconPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Draw bell body
    final bellRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.25,
        size.height * 0.15,
        size.width * 0.5,
        size.height * 0.5,
      ),
      Radius.circular(size.width * 0.15),
    );
    canvas.drawRRect(bellRect, paint);

    // Draw bell bottom
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.35,
        size.height * 0.6,
        size.width * 0.3,
        size.height * 0.15,
      ),
      paint,
    );

    // Draw bell clapper
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.75),
      size.width * 0.08,
      paint,
    );

    // Draw shine
    final shinePaint = Paint()
      ..color = color.withValues(alpha: 0.4)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(size.width * 0.55, size.height * 0.3),
      size.width * 0.12,
      shinePaint,
    );
  }

  @override
  bool shouldRepaint(_BellIconPainter oldDelegate) => false;
}
