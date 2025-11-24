import 'dart:math' as math;
import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// Star ratings for your island, just like Isabelle's evaluations.
///
/// ## What it does
///
/// Displays a row of stars representing a rating value. Supports full stars, half
/// stars, and interactive ratings. Stars are drawn with CustomPaint for crisp
/// rendering at any size. Optional tap handler for user ratings.
///
/// ## Contract
///
/// - **rating**: Current rating value (required, typically 0-5)
/// - **maxStars**: Maximum number of stars (defaults to 5)
/// - **starSize**: Size of each star in logical pixels (defaults to 24.0)
/// - **allowHalfStars**: Whether to show half-filled stars (defaults to false)
/// - **onRatingChanged**: Optional callback when user taps star (makes interactive)
/// - **activeColor**: Filled star color (defaults to theme warning color - gold)
/// - **inactiveColor**: Empty star color (defaults to secondary text at 30% opacity)
///
/// Visual specs:
/// - Stars drawn with CustomPaint using _StarPainter
/// - Horizontal padding: 2px between stars
/// - Fill percentage: 0.0 (empty), 0.5 (half), or 1.0 (full)
/// - Half stars clipped horizontally at 50% width
///
/// Interactive behavior:
/// - If onRatingChanged provided, each star becomes tappable
/// - Tapping star sets rating to that star's value (1, 2, 3, etc.)
/// - No partial rating from tap - always full star values
///
/// ## Quick start
///
/// ```dart
/// // Display-only rating
/// ACUIStarRating(
///   rating: 4.5,
///   allowHalfStars: true,
/// )
///
/// // Interactive rating
/// ACUIStarRating(
///   rating: currentRating,
///   onRatingChanged: (newRating) {
///     setState(() => currentRating = newRating);
///   },
/// )
///
/// // Custom colors
/// ACUIStarRating(
///   rating: 3,
///   activeColor: Colors.amber,
///   inactiveColor: Colors.grey.shade300,
/// )
///
/// // Large rating display
/// ACUIStarRating(
///   rating: 5,
///   starSize: 32,
///   maxStars: 5,
/// )
///
/// // Different scale (1-10 with 10 stars)
/// ACUIStarRating(
///   rating: 7,
///   maxStars: 10,
///   starSize: 20,
/// )
/// ```
///
/// ## Developer tips
///
/// **Accessibility**: Add semantic labels for screen readers:
/// ```dart
/// Semantics(
///   label: 'Rating: ${rating.toStringAsFixed(1)} out of $maxStars stars',
///   child: ACUIStarRating(rating: rating),
/// )
/// ```
///
/// **Performance**: CustomPaint is efficient. Safe to use many ratings in lists.
/// Each star is a separate painter instance but rendering is fast.
///
/// **Half stars**: When allowHalfStars is true, stars check if rating is between
/// N-0.5 and N. For display accuracy, round rating to nearest 0.5:
/// ```dart
/// final displayRating = (rating * 2).round() / 2;
/// ACUIStarRating(rating: displayRating, allowHalfStars: true)
/// ```
///
/// **Interactive precision**: Tapping always selects full star values. For half-star
/// selection, implement custom tap logic:
/// ```dart
/// GestureDetector(
///   onTapDown: (details) {
///     final starWidth = starSize + 4; // Include padding
///     final tapX = details.localPosition.dx;
///     final starIndex = (tapX / starWidth).floor();
///     final offsetInStar = (tapX % starWidth) / starWidth;
///     final newRating = starIndex + (offsetInStar > 0.5 ? 1.0 : 0.5);
///     onRatingChanged(newRating);
///   },
///   child: ACUIStarRating(...),
/// )
/// ```
///
/// **Star path**: The _createStarPath method (in _StarPainter) generates five-pointed
/// star geometry. Uses sine/cosine for point calculation.
///
/// ## Common patterns
///
/// **Review card**:
/// ```dart
/// ACUICard(
///   child: Column(
///     crossAxisAlignment: CrossAxisAlignment.start,
///     children: [
///       Row(
///         mainAxisAlignment: MainAxisAlignment.spaceBetween,
///         children: [
///           Text(review.authorName, style: ACUITextStyles.titleMedium),
///           ACUIStarRating(
///             rating: review.rating,
///             starSize: 16,
///             allowHalfStars: true,
///           ),
///         ],
///       ),
///       SizedBox(height: ACUISpacing.sm),
///       Text(review.comment, style: ACUITextStyles.bodyMedium),
///     ],
///   ),
/// )
/// ```
///
/// **Interactive rating form**:
/// ```dart
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   children: [
///     Text('Rate your experience:', style: ACUITextStyles.labelLarge),
///     SizedBox(height: ACUISpacing.sm),
///     ACUIStarRating(
///       rating: userRating,
///       starSize: 40,
///       onRatingChanged: (newRating) {
///         setState(() => userRating = newRating);
///       },
///     ),
///     SizedBox(height: ACUISpacing.xs),
///     Text(
///       getRatingLabel(userRating),
///       style: ACUITextStyles.labelMedium.copyWith(
///         color: theme.textSecondaryColor,
///       ),
///     ),
///   ],
/// )
///
/// String getRatingLabel(double rating) {
///   if (rating == 0) return 'Tap to rate';
///   if (rating <= 1) return 'Poor';
///   if (rating <= 2) return 'Fair';
///   if (rating <= 3) return 'Good';
///   if (rating <= 4) return 'Great';
///   return 'Excellent!';
/// }
/// ```
///
/// **Product listing**:
/// ```dart
/// ACUIListTile(
///   leading: ACUIAvatar(
///     radius: 24,
///     image: AssetImage(product.imageUrl),
///   ),
///   title: Text(product.name),
///   subtitle: Row(
///     children: [
///       ACUIStarRating(
///         rating: product.averageRating,
///         starSize: 14,
///         allowHalfStars: true,
///       ),
///       SizedBox(width: ACUISpacing.xs),
///       Text(
///         '(${product.reviewCount})',
///         style: ACUITextStyles.labelSmall,
///       ),
///     ],
///   ),
///   trailing: ACUIBellCounter(amount: product.price),
/// )
/// ```
///
/// **Island rating display**:
/// ```dart
/// ACUICard(
///   child: Column(
///     children: [
///       Text('Island Rating', style: ACUITextStyles.titleLarge),
///       SizedBox(height: ACUISpacing.md),
///       ACUIStarRating(
///         rating: islandRating,
///         starSize: 48,
///       ),
///       SizedBox(height: ACUISpacing.sm),
///       Text(
///         '$islandRating out of 5 stars',
///         style: ACUITextStyles.bodyLarge,
///       ),
///       SizedBox(height: ACUISpacing.xs),
///       Text(
///         getIsabelleComment(islandRating),
///         style: ACUITextStyles.bodySmall.copyWith(
///           color: theme.textSecondaryColor,
///         ),
///         textAlign: TextAlign.center,
///       ),
///     ],
///   ),
/// )
/// ```
///
/// **Summary statistics**:
/// ```dart
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   children: [
///     Row(
///       children: [
///         Text(
///           averageRating.toStringAsFixed(1),
///           style: ACUITextStyles.displayLarge,
///         ),
///         SizedBox(width: ACUISpacing.md),
///         Column(
///           crossAxisAlignment: CrossAxisAlignment.start,
///           children: [
///             ACUIStarRating(
///               rating: averageRating,
///               starSize: 20,
///               allowHalfStars: true,
///             ),
///             Text(
///               '$totalReviews reviews',
///               style: ACUITextStyles.labelSmall,
///             ),
///           ],
///         ),
///       ],
///     ),
///     SizedBox(height: ACUISpacing.md),
///     ...List.generate(5, (index) {
///       final stars = 5 - index;
///       final count = ratingCounts[stars] ?? 0;
///       final percentage = totalReviews > 0 ? count / totalReviews : 0.0;
///
///       return Padding(
///         padding: EdgeInsets.only(bottom: ACUISpacing.xs),
///         child: Row(
///           children: [
///             Text('$stars', style: ACUITextStyles.labelSmall),
///             SizedBox(width: ACUISpacing.xs),
///             Expanded(
///               child: LinearProgressIndicator(
///                 value: percentage,
///                 backgroundColor: theme.surfaceSecondaryColor,
///                 color: theme.warningColor,
///               ),
///             ),
///             SizedBox(width: ACUISpacing.xs),
///             Text('$count', style: ACUITextStyles.labelSmall),
///           ],
///         ),
///       );
///     }),
///   ],
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUICard**: Review and rating displays
/// - **ACUIListTile**: Product ratings in lists
/// - **ACUIButton**: Submit rating buttons
/// - **Text**: Rating labels and counts
///
/// ## Platform notes
///
/// - CustomPaint with _StarPainter for vector rendering
/// - Stars scale perfectly at any size (no pixelation)
/// - GestureDetector for tap interactions (no ripple)
/// - Canvas clipping for half-star rendering
/// - No Material or Cupertino dependencies
/// - Works identically on all platforms
///
/// See also: [ACUIBellCounter], [ACUICard], [CustomPaint]
class ACUIStarRating extends StatelessWidget {
  const ACUIStarRating({
    required this.rating,
    this.maxStars = 5,
    this.starSize = 24.0,
    this.allowHalfStars = false,
    this.onRatingChanged,
    this.activeColor,
    this.inactiveColor,
    super.key,
  });

  final double rating;
  final int maxStars;
  final double starSize;
  final bool allowHalfStars;
  final ValueChanged<double>? onRatingChanged;
  final Color? activeColor;
  final Color? inactiveColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveActiveColor = activeColor ?? theme.warningColor;
    final effectiveInactiveColor =
        inactiveColor ?? theme.textSecondaryColor.withValues(alpha: 0.3);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxStars, (index) {
        final starValue = index + 1;
        final isFilled = rating >= starValue;
        final isHalfFilled =
            allowHalfStars && rating >= starValue - 0.5 && rating < starValue;

        return GestureDetector(
          onTap: onRatingChanged != null
              ? () => onRatingChanged!(starValue.toDouble())
              : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: CustomPaint(
              size: Size(starSize, starSize),
              painter: _StarPainter(
                fillPercentage: isFilled
                    ? 1.0
                    : isHalfFilled
                    ? 0.5
                    : 0.0,
                activeColor: effectiveActiveColor,
                inactiveColor: effectiveInactiveColor,
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _StarPainter extends CustomPainter {
  _StarPainter({
    required this.fillPercentage,
    required this.activeColor,
    required this.inactiveColor,
  });

  final double fillPercentage;
  final Color activeColor;
  final Color inactiveColor;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _createStarPath(size);

    // Draw inactive star
    final inactivePaint = Paint()
      ..color = inactiveColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, inactivePaint);

    // Draw active star (clipped)
    if (fillPercentage > 0) {
      canvas.save();
      canvas.clipRect(
        Rect.fromLTWH(0, 0, size.width * fillPercentage, size.height),
      );
      final activePaint = Paint()
        ..color = activeColor
        ..style = PaintingStyle.fill;
      canvas.drawPath(path, activePaint);
      canvas.restore();
    }
  }

  Path _createStarPath(Size size) {
    final path = Path();
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final outerRadius = size.width / 2;
    final innerRadius = outerRadius * 0.4;

    for (var i = 0; i < 10; i++) {
      final angle = (i * 36 - 90) * math.pi / 180;
      final radius = i.isEven ? outerRadius : innerRadius;
      final x = centerX + radius * math.cos(angle);
      final y = centerY + radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(_StarPainter oldDelegate) =>
      oldDelegate.fillPercentage != fillPercentage;
}
