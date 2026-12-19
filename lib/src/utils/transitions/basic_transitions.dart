part of '../acui_page_transitions.dart';

Widget? _buildBasicPageTransition(
  ACUIPageTransitionType type,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
  Curve curve,
) {
  final curvedAnimation = CurvedAnimation(parent: animation, curve: curve);
  switch (type) {
    case ACUIPageTransitionType.slide:
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).animate(curvedAnimation),
        child: child,
      );

    case ACUIPageTransitionType.fade:
      return FadeTransition(opacity: curvedAnimation, child: child);

    case ACUIPageTransitionType.scale:
      return ScaleTransition(
        scale: Tween<double>(begin: 0.8, end: 1.0).animate(curvedAnimation),
        child: FadeTransition(opacity: curvedAnimation, child: child),
      );

    case ACUIPageTransitionType.rotation:
      return RotationTransition(
        turns: Tween<double>(begin: 0.95, end: 1.0).animate(curvedAnimation),
        child: FadeTransition(opacity: curvedAnimation, child: child),
      );

    case ACUIPageTransitionType.slideUp:
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.0, 1.0),
          end: Offset.zero,
        ).animate(curvedAnimation),
        child: child,
      );

    case ACUIPageTransitionType.zoom:
      return ScaleTransition(
        scale: Tween<double>(begin: 0.5, end: 1.0).animate(curvedAnimation),
        child: FadeTransition(
          opacity: Tween<double>(begin: 0.0, end: 1.0).animate(curvedAnimation),
          child: child,
        ),
      );

    case ACUIPageTransitionType.slideFade:
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.3, 0.0),
          end: Offset.zero,
        ).animate(curvedAnimation),
        child: FadeTransition(opacity: curvedAnimation, child: child),
      );

    // 🎪 ¡NUEVAS TRANSICIONES JUGUETONAS!

    case ACUIPageTransitionType.bounce:
      // ¡Rebote juguetón como saltar en la isla!
      final bounceAnimation = CurvedAnimation(
        parent: animation,
        curve: Curves.elasticOut,
      );
      return ScaleTransition(
        scale: Tween<double>(begin: 0.3, end: 1.0).animate(bounceAnimation),
        child: FadeTransition(opacity: curvedAnimation, child: child),
      );

    case ACUIPageTransitionType.starSpin:
      // ¡Estrella giratoria mágica!
      return RotationTransition(
        turns: Tween<double>(begin: -0.5, end: 0.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
        ),
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          ),
          child: child,
        ),
      );

    case ACUIPageTransitionType.floatingBalloon:
      // ¡Globo que flota desde abajo!
      final balloonAnimation = CurvedAnimation(
        parent: animation,
        curve: Curves.bounceOut,
      );
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.0, 1.5),
          end: Offset.zero,
        ).animate(balloonAnimation),
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.5, end: 1.0).animate(balloonAnimation),
          child: child,
        ),
      );

    case ACUIPageTransitionType.fallingLeaf:
      // ¡Hoja cayendo y girando!
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.3, -1.0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
        child: RotationTransition(
          turns: Tween<double>(begin: -0.2, end: 0.0).animate(curvedAnimation),
          child: FadeTransition(opacity: curvedAnimation, child: child),
        ),
      );
    default:
      return null;
  }
}
