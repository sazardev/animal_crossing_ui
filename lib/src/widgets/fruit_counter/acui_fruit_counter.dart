import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';

/// Fruit types for the counter
enum FruitType { apple, orange, pear, peach, cherry }

/// A fruit counter widget with Animal Crossing style for counting your harvest.
class ACUIFruitCounter extends StatelessWidget {
  const ACUIFruitCounter({
    required this.fruitType,
    required this.count,
    this.onIncrement,
    this.onDecrement,
    this.showControls = true,
    super.key,
  });

  final FruitType fruitType;
  final int count;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;
  final bool showControls;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Container(
      padding: const EdgeInsets.all(ACUISpacing.md),
      decoration: BoxDecoration(
        color: theme.contentColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: theme.borderLightColor, width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            container: true,
            label: '${_getFruitName()}: $count',
            child: ExcludeSemantics(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomPaint(
                    size: const Size(48, 48),
                    painter: _FruitPainter(fruitType, _getFruitColor()),
                  ),
                  const SizedBox(height: ACUISpacing.sm),
                  Text(
                    '$count',
                    style: ACUITextStyles.headlineMedium.copyWith(
                      color: theme.textColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: ACUISpacing.xs),
                  Text(
                    _getFruitName(),
                    style: ACUITextStyles.bodyMedium.copyWith(
                      color: theme.textMutedColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (showControls) ...[
            const SizedBox(height: ACUISpacing.sm),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildButton(context, '-', onDecrement),
                const SizedBox(width: ACUISpacing.sm),
                _buildButton(context, '+', onIncrement),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    String label,
    VoidCallback? onPressed,
  ) {
    final theme = ACUITheme.of(context);

    final action = label == '+' ? 'Increase' : 'Decrease';
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: '$action ${_getFruitName()} count',
      child: Focus(
        canRequestFocus: onPressed != null,
        child: MouseRegion(
          cursor: onPressed != null
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onPressed == null
                ? null
                : () {
                    ACUISounds.play(context, ACUISound.tap);
                    onPressed();
                  },
            child: Opacity(
              opacity: onPressed != null ? 1 : 0.5,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: ACUIColors.background,
                  shape: BoxShape.circle,
                  border: Border.all(color: theme.borderColor, width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: ACUIColors.shadowButton,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: ExcludeSemantics(
                    child: Text(
                      label,
                      style: ACUITextStyles.headlineSmall.copyWith(
                        color: ACUIColors.textPrimary,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _getFruitName() {
    switch (fruitType) {
      case FruitType.apple:
        return 'Apple';
      case FruitType.orange:
        return 'Orange';
      case FruitType.pear:
        return 'Pear';
      case FruitType.peach:
        return 'Peach';
      case FruitType.cherry:
        return 'Cherry';
    }
  }

  Color _getFruitColor() {
    switch (fruitType) {
      case FruitType.apple:
        return const Color(0xFFE74C3C);
      case FruitType.orange:
        return const Color(0xFFFF8C42);
      case FruitType.pear:
        return const Color(0xFF9ACD7B);
      case FruitType.peach:
        return const Color(0xFFFFB7C5);
      case FruitType.cherry:
        return const Color(0xFFC0392B);
    }
  }
}

class _FruitPainter extends CustomPainter {
  _FruitPainter(this.fruitType, this.color);

  final FruitType fruitType;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final center = Offset(size.width * 0.5, size.height * 0.5);

    // Draw simple fruit shapes
    switch (fruitType) {
      case FruitType.apple:
      case FruitType.orange:
      case FruitType.peach:
        // Circle for apple, orange, peach
        canvas.drawCircle(center, size.width * 0.35, paint);
        // Add leaf
        _drawLeaf(canvas, size, Offset(size.width * 0.6, size.height * 0.2));
      case FruitType.pear:
        // Pear shape - two circles
        canvas.drawCircle(
          Offset(size.width * 0.5, size.height * 0.6),
          size.width * 0.35,
          paint,
        );
        canvas.drawCircle(
          Offset(size.width * 0.5, size.height * 0.3),
          size.width * 0.25,
          paint,
        );
        _drawLeaf(canvas, size, Offset(size.width * 0.6, size.height * 0.15));
      case FruitType.cherry:
        // Two small circles for cherries
        final cherry1 = Offset(size.width * 0.4, size.height * 0.6);
        final cherry2 = Offset(size.width * 0.6, size.height * 0.6);
        canvas.drawCircle(cherry1, size.width * 0.2, paint);
        canvas.drawCircle(cherry2, size.width * 0.2, paint);
        // Stems
        final stemPaint = Paint()
          ..color = const Color(0xFF8B4513)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2;
        canvas.drawLine(
          cherry1,
          Offset(size.width * 0.5, size.height * 0.2),
          stemPaint,
        );
        canvas.drawLine(
          cherry2,
          Offset(size.width * 0.5, size.height * 0.2),
          stemPaint,
        );
        _drawLeaf(canvas, size, Offset(size.width * 0.5, size.height * 0.15));
    }
  }

  void _drawLeaf(Canvas canvas, Size size, Offset position) {
    final leafPaint = Paint()
      ..color = const Color(0xFF9ACD7B)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(position.dx, position.dy);
    path.quadraticBezierTo(
      position.dx - 5,
      position.dy - 5,
      position.dx,
      position.dy - 8,
    );
    path.quadraticBezierTo(
      position.dx + 5,
      position.dy - 5,
      position.dx,
      position.dy,
    );
    canvas.drawPath(path, leafPaint);
  }

  @override
  bool shouldRepaint(_FruitPainter oldDelegate) =>
      fruitType != oldDelegate.fruitType || color != oldDelegate.color;
}
