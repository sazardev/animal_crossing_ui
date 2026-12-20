import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_reference_tokens.dart';

part 'parts/star_item.dart';
part 'parts/star_painter.dart';

/// A playful Animal Island star rating.
///
/// Stars are outlined in warm tan when inactive (`#C4B89E`) and fill with
/// golden yellow (`#F5C31C`) with a deep golden outline, plus a tiny face that
/// only appears on active stars. Selecting a star plays a spring pop.
class ACUIStarRating extends StatefulWidget {
  const ACUIStarRating({
    required this.rating,
    this.maxStars = 5,
    this.starSize = 26.0,
    this.allowHalfStars = false,
    this.onRatingChanged,
    this.activeColor,
    this.inactiveColor,
    this.showFace = true,
    super.key,
  });

  final double rating;
  final int maxStars;
  final double starSize;
  final bool allowHalfStars;
  final ValueChanged<double>? onRatingChanged;
  final Color? activeColor;
  final Color? inactiveColor;
  final bool showFace;

  @override
  State<ACUIStarRating> createState() => _ACUIStarRatingState();
}

class _ACUIStarRatingState extends State<ACUIStarRating> {
  int _popIndex = -1;

  void _select(int index, double fraction) {
    if (widget.onRatingChanged == null) return;
    ACUISounds.play(context, ACUISound.select);
    setState(() => _popIndex = index);
    final value = fraction > 0.75
        ? index + 1.0
        : (widget.allowHalfStars ? index + 0.5 : index + 1.0);
    widget.onRatingChanged!(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final activeColor = widget.activeColor ?? theme.warningColor;
    final inactiveColor =
        widget.inactiveColor ?? ACUIReferenceColors.starInactive;
    final gap = widget.starSize >= 32
        ? 8.0
        : (widget.starSize >= 24 ? 6.0 : 4.0);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < widget.maxStars; i++) ...[
          if (i > 0) SizedBox(width: gap),
          Semantics(
            container: true,
            button: widget.onRatingChanged != null,
            selected: widget.rating >= i + 1,
            label: 'Rate ${i + 1} of ${widget.maxStars} stars',
            child: _StarItem(
              key: ValueKey('star_$i'),
              size: widget.starSize,
              fill: (widget.rating - i).clamp(0.0, 1.0),
              activeColor: activeColor,
              inactiveColor: inactiveColor,
              showFace: widget.showFace && !theme.isDark,
              faceColor: theme.bodyTextColor,
              animate: widget.onRatingChanged != null,
              pop: _popIndex == i,
              onTapFraction: (fraction) => _select(i, fraction),
            ),
          ),
        ],
      ],
    );
  }
}
