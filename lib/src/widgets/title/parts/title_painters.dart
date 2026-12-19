part of '../acui_title.dart';

class _WingPainter extends CustomPainter {
  const _WingPainter({required this.color, required this.left});

  final Color color;
  final bool left;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path();
    if (left) {
      path
        ..moveTo(w, 0)
        ..lineTo(w, h)
        ..lineTo(0, h)
        ..lineTo(w * 0.3, h * 0.5)
        ..lineTo(0, 0)
        ..close();
    } else {
      path
        ..moveTo(0, 0)
        ..lineTo(w, 0)
        ..lineTo(w * 0.7, h * 0.5)
        ..lineTo(w, h)
        ..lineTo(0, h)
        ..close();
    }
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_WingPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.left != left;
}

class _FoldPainter extends CustomPainter {
  const _FoldPainter({required this.color, required this.left});

  final Color color;
  final bool left;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path();
    if (left) {
      path
        ..moveTo(0, 0)
        ..lineTo(w, 0)
        ..lineTo(0, h)
        ..close();
    } else {
      path
        ..moveTo(w, 0)
        ..lineTo(0, 0)
        ..lineTo(w, h)
        ..close();
    }
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_FoldPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.left != left;
}

class _TabClipper extends CustomClipper<Path> {
  const _TabClipper({required this.cut});

  final double cut;

  @override
  Path getClip(Size size) {
    final c = cut.clamp(0.0, size.shortestSide);
    const r = 5.0;
    return Path()
      ..moveTo(r, 0)
      ..lineTo(size.width - r, 0)
      ..quadraticBezierTo(size.width, 0, size.width, r)
      ..lineTo(size.width, size.height - c)
      ..lineTo(size.width - c, size.height)
      ..lineTo(r, size.height)
      ..quadraticBezierTo(0, size.height, 0, size.height - r)
      ..lineTo(0, r)
      ..quadraticBezierTo(0, 0, r, 0)
      ..close();
  }

  @override
  bool shouldReclip(_TabClipper oldClipper) => oldClipper.cut != cut;
}

class _CornerFoldPainter extends CustomPainter {
  const _CornerFoldPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_CornerFoldPainter oldDelegate) =>
      oldDelegate.color != color;
}
