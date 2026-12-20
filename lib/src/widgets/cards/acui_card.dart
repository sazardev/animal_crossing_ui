import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_palette.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../../theme/acui_motion.dart';
import '../../utils/acui_border_radius.dart';
import '../../utils/acui_painters.dart';
import '../common/acui_hover_builder.dart';

part 'parts/card_style.dart';

/// Visual variants of [ACUICard].
enum ACUICardVariant {
  /// Standard cream content card (`rgb(247, 243, 223)`, 20px radius).
  standard,

  /// Dashed-border placeholder card.
  dashed,

  /// Polka-dot pattern card with a tinted border.
  pattern,
}

/// A fundamental Animal Island content card.
///
/// Cream parchment surface with 20px corners, warm brown body text and optional
/// island palette colors, pattern polish, dashed outline and hover lift.
class ACUICard extends StatelessWidget {
  const ACUICard({
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
    this.color,
    this.borderColor,
    this.borderRadius = ACUIBorderRadius.card,
    this.width,
    this.height,
    this.variant = ACUICardVariant.standard,
    this.islandColor,
    this.hoverable = false,
    this.onTap,
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final Color? borderColor;
  final double borderRadius;
  final double? width;
  final double? height;
  final ACUICardVariant variant;
  final ACUIIslandColor? islandColor;
  final bool hoverable;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final interactive = hoverable || onTap != null;
    final radius = BorderRadius.circular(borderRadius);

    Widget buildCard(bool hovered) {
      final theme = ACUITheme.of(context);
      final visual = _CardVisual.resolve(widget: this, theme: theme);
      final content = DefaultTextStyle(
        style: ACUITextStyles.bodyMedium.copyWith(
          color: visual.foreground,
          fontWeight: FontWeight.w500,
        ),
        child: child,
      );

      final surface = _CardSurface(
        visual: visual,
        padding: padding,
        radius: radius,
        borderRadiusValue: borderRadius,
        hovered: hovered && hoverable,
        child: content,
      );
      final canLift = hovered && hoverable && !visual.isDashed;

      return AnimatedContainer(
        duration: ACUIAnimations.slow,
        curve: ACUIAnimations.standard,
        width: width,
        height: height,
        transform: Matrix4.translationValues(0, canLift ? -2 : 0, 0),
        child: surface,
      );
    }

    Widget result = interactive
        ? ACUIHoverBuilder(
            cursor: onTap != null
                ? SystemMouseCursors.click
                : SystemMouseCursors.basic,
            builder: (context, hovered) => buildCard(hovered),
          )
        : buildCard(false);

    if (onTap != null) {
      result = _InteractiveCard(
        onTap: onTap!,
        borderRadius: borderRadius,
        child: result,
      );
    }
    return result;
  }
}

class _InteractiveCard extends StatefulWidget {
  const _InteractiveCard({
    required this.onTap,
    required this.borderRadius,
    required this.child,
  });

  final VoidCallback onTap;
  final double borderRadius;
  final Widget child;

  @override
  State<_InteractiveCard> createState() => _InteractiveCardState();
}

class _InteractiveCardState extends State<_InteractiveCard> {
  bool _focused = false;

  void _activate() {
    ACUISounds.play(context, ACUISound.tap);
    widget.onTap();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      _activate();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    Widget result = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _activate,
      child: widget.child,
    );
    if (_focused) {
      result = CustomPaint(
        foregroundPainter: _CardFocusRing(
          color: theme.primaryColor,
          radius: widget.borderRadius,
        ),
        child: result,
      );
    }
    return Semantics(
      button: true,
      child: Focus(
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: _handleKey,
        child: result,
      ),
    );
  }
}

class _CardFocusRing extends CustomPainter {
  const _CardFocusRing({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-3, -3, size.width + 6, size.height + 6),
      Radius.circular(radius + 3),
    );
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_CardFocusRing oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}

class _CardSurface extends StatelessWidget {
  const _CardSurface({
    required this.visual,
    required this.padding,
    required this.radius,
    required this.borderRadiusValue,
    required this.hovered,
    required this.child,
  });

  final _CardVisual visual;
  final EdgeInsets padding;
  final BorderRadius radius;
  final double borderRadiusValue;
  final bool hovered;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (visual.isPattern) return _buildPattern();
    if (visual.isDashed) return _buildDashed();
    return AnimatedContainer(
      duration: ACUIAnimations.slow,
      curve: ACUIAnimations.standard,
      padding: padding,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: visual.background,
        borderRadius: radius,
        border: visual.borderWidth > 0
            ? Border.all(color: visual.border, width: visual.borderWidth)
            : null,
      ),
      child: child,
    );
  }

  Widget _buildPattern() {
    final painter = ACUIDotsPainter(
      backgroundColor: visual.background,
      primaryDotColor: visual.primaryDot,
      secondaryDotColor: visual.secondaryDot,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: visual.border, width: visual.borderWidth),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: CustomPaint(
          painter: painter,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }

  Widget _buildDashed() {
    return ClipRRect(
      borderRadius: radius,
      child: ColoredBox(
        color: visual.background,
        child: CustomPaint(
          foregroundPainter: ACUIDashedBorderPainter(
            color: hovered
                ? ACUIReferenceColors.cardPatternBorder
                : visual.border,
            strokeWidth: visual.borderWidth,
            radius: borderRadiusValue,
            dashLength: 6,
            gapLength: 4,
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
