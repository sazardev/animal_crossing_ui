import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// Fruit types for the counter
enum FruitType { apple, orange, pear, peach, cherry }

/// A fruit counter widget with Animal Crossing style - count your harvest! 🍎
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
        color: theme.surfaceColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Fruit icon
          CustomPaint(
            size: const Size(48, 48),
            painter: _FruitPainter(fruitType, _getFruitColor()),
          ),
          const SizedBox(height: ACUISpacing.sm),
          // Count
          Text(
            '$count',
            style: ACUITextStyles.headlineMedium.copyWith(
              color: theme.textColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: ACUISpacing.xs),
          // Fruit name
          Text(
            _getFruitName(),
            style: ACUITextStyles.bodyMedium.copyWith(
              color: theme.textColor.withValues(alpha: 0.8),
            ),
          ),
          // Controls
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

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: theme.primaryColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
        ),
        child: Center(
          child: Text(
            label,
            style: ACUITextStyles.headlineSmall.copyWith(
              color: theme.surfaceColor,
              fontWeight: FontWeight.w700,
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
        break;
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
        break;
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
        break;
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
