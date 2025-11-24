import 'package:flutter/widgets.dart';
import 'dart:math' as math;

/// 🎬 Page transition types - fun animations for screen changes!
enum ACUIPageTransitionType {
  /// Slide from right (default)
  slide,

  /// Fade in/out
  fade,

  /// Scale up/down
  scale,

  /// Rotate while fading
  rotation,

  /// Slide from bottom (like a modal)
  slideUp,

  /// Zoom and fade (playful!)
  zoom,

  /// Slide and fade combined
  slideFade,

  /// 🎪 NUEVO: Rebote juguetón - ¡como saltar en la isla!
  bounce,

  /// 🌟 NUEVO: Estrella giratoria - ¡efecto mágico AC!
  starSpin,

  /// 🎈 NUEVO: Globo flotante - ¡sube desde abajo rebotando!
  floatingBalloon,

  /// 🍃 NUEVO: Hoja cayendo - ¡gira mientras entra!
  fallingLeaf,

  /// 📦 NUEVO: Caja sorpresa - ¡se abre revelando la pantalla!
  surpriseBox,

  /// 🌊 NUEVO: Ola del mar - ¡entra como las olas en la playa!
  oceanWave,

  /// 🎯 NUEVO: Zoom elástico - ¡rebota al entrar!
  elasticZoom,

  /// 🎪 NUEVO: Carrusel - ¡gira en 3D como un carrusel!
  carousel,

  /// 🦘 NUEVO: Super Bounce - ¡rebote extra exagerado!
  superBounce,

  /// 🎾 NUEVO: Bounce Ball - ¡rebota de lado a lado!
  bounceBall,

  /// 🌸 NUEVO: Spring Pop - ¡aparece con resorte desde el centro!
  springPop,

  /// 🎊 NUEVO: Party Bounce - ¡rebota en múltiples direcciones!
  partyBounce,

  /// 🏐 NUEVO: Bounce Slide - ¡rebota mientras entra desde el lado!
  bounceSlide,

  /// 💫 NUEVO: Elastic Scale - ¡escala con rebote elástico extremo!
  elasticScale,
}

/// 🎨 Animal Crossing style page transitions!
///
/// Navigate between screens with fun, playful animations
/// just like transitioning between areas in the game! 🏝️
class ACUIPageTransition<T> extends PageRouteBuilder<T> {
  ACUIPageTransition({
    required this.child,
    this.type = ACUIPageTransitionType.slide,
    this.duration = const Duration(milliseconds: 300),
    this.reverseDuration = const Duration(milliseconds: 300),
    this.curve = Curves.easeInOut,
    super.settings,
  }) : super(
         pageBuilder: (context, animation, secondaryAnimation) => child,
         transitionDuration: duration,
         reverseTransitionDuration: reverseDuration,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           return _buildTransition(
             type,
             animation,
             secondaryAnimation,
             child,
             curve,
           );
         },
       );

  final Widget child;
  final ACUIPageTransitionType type;
  final Duration duration;
  final Duration reverseDuration;
  final Curve curve;

  static Widget _buildTransition(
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
            opacity: Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).animate(curvedAnimation),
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
            scale: Tween<double>(
              begin: 0.5,
              end: 1.0,
            ).animate(balloonAnimation),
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
            turns: Tween<double>(
              begin: -0.2,
              end: 0.0,
            ).animate(curvedAnimation),
            child: FadeTransition(opacity: curvedAnimation, child: child),
          ),
        );

      case ACUIPageTransitionType.surpriseBox:
        // ¡Caja sorpresa que se abre!
        final boxAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutBack,
        );
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateX((1 - animation.value) * math.pi / 2),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.5, end: 1.0).animate(boxAnimation),
            child: child,
          ),
        );

      case ACUIPageTransitionType.oceanWave:
        // ¡Ola del mar ondulante!
        return SlideTransition(
          position:
              Tween<Offset>(
                begin: const Offset(-1.2, 0.0),
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeInOutCubic,
                ),
              ),
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..translateByDouble(
                0.0,
                math.sin((1 - animation.value) * math.pi * 2) * 20,
                0.0,
                0.0,
              ),
            child: child,
          ),
        );

      case ACUIPageTransitionType.elasticZoom:
        // ¡Zoom elástico rebotón!
        final elasticAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.elasticOut,
        );
        return ScaleTransition(
          scale: Tween<double>(begin: 0.0, end: 1.0).animate(elasticAnimation),
          child: RotationTransition(
            turns: Tween<double>(
              begin: 0.1,
              end: 0.0,
            ).animate(elasticAnimation),
            child: child,
          ),
        );

      case ACUIPageTransitionType.carousel:
        // ¡Carrusel 3D giratorio!
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY((1 - animation.value) * math.pi / 2),
          child: FadeTransition(
            opacity: Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.easeIn)),
            child: child,
          ),
        );

      case ACUIPageTransitionType.superBounce:
        // 🦘 ¡SUPER REBOTE! - Bounce extremadamente exagerado
        final superBounceAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.elasticOut, // Más elástico que el bounce normal
        );
        return ScaleTransition(
          scale: Tween<double>(
            begin: 0.0, // Desde nada para un efecto dramático
            end: 1.0,
          ).animate(superBounceAnimation),
          child: RotationTransition(
            turns: Tween<double>(
              begin: 0.15, // Más rotación que el bounce normal
              end: 0.0,
            ).animate(superBounceAnimation),
            child: child,
          ),
        );

      case ACUIPageTransitionType.bounceBall:
        // 🎾 ¡PELOTA REBOTADORA! - Rebota de lado a lado
        return SlideTransition(
          position:
              Tween<Offset>(
                begin: const Offset(1.5, 0.0), // Entra desde la derecha
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.bounceOut, // Efecto de pelota rebotando
                ),
              ),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.5, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.elasticOut),
            ),
            child: child,
          ),
        );

      case ACUIPageTransitionType.springPop:
        // 🌸 ¡POP DE RESORTE! - Aparece desde el centro con resorte
        final springAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.elasticOut,
        );
        return ScaleTransition(
          scale: Tween<double>(
            begin: 0.1, // Muy pequeño al inicio
            end: 1.0,
          ).animate(springAnimation),
          child: RotationTransition(
            turns: Tween<double>(
              begin: -0.3, // Gira bastante mientras hace pop
              end: 0.0,
            ).animate(springAnimation),
            child: FadeTransition(
              opacity: Tween<double>(begin: 0.0, end: 1.0).animate(animation),
              child: child,
            ),
          ),
        );

      case ACUIPageTransitionType.partyBounce:
        // 🎊 ¡FIESTA DE REBOTES! - Rebota en múltiples direcciones
        final partyAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.elasticOut,
        );
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..translateByDouble(
              math.sin((1 - animation.value) * math.pi * 4) * 30, // Rebote X
              math.cos((1 - animation.value) * math.pi * 4) * 30, // Rebote Y
              0.0,
              0.0,
            ),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.2, end: 1.0).animate(partyAnimation),
            child: RotationTransition(
              turns: Tween<double>(
                begin: 0.25,
                end: 0.0,
              ).animate(partyAnimation),
              child: child,
            ),
          ),
        );

      case ACUIPageTransitionType.bounceSlide:
        // 🏐 ¡DESLIZAMIENTO REBOTÓN! - Entra desde el lado rebotando
        return SlideTransition(
          position:
              Tween<Offset>(
                begin: const Offset(0.0, 1.2), // Entra desde abajo
                end: Offset.zero,
              ).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.bounceOut, // Rebote al llegar
                ),
              ),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.7, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.elasticOut),
            ),
            child: RotationTransition(
              turns: Tween<double>(begin: -0.05, end: 0.0).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOut),
              ),
              child: child,
            ),
          ),
        );

      case ACUIPageTransitionType.elasticScale:
        // 💫 ¡ESCALA ELÁSTICA EXTREMA! - El rebote más elástico de todos
        final megaElasticAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.elasticOut,
        );
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..scaleByDouble(
              1.0 + math.sin((1 - animation.value) * math.pi * 3) * 0.1,
              1.0 + math.cos((1 - animation.value) * math.pi * 3) * 0.1,
              1.0,
              1.0,
            ),
          child: ScaleTransition(
            scale: Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).animate(megaElasticAnimation),
            child: RotationTransition(
              turns: Tween<double>(
                begin: 0.2,
                end: 0.0,
              ).animate(megaElasticAnimation),
              child: child,
            ),
          ),
        );
    }
  }
}

/// 🌀 Circular reveal transition - like discovering a new area!
class ACUICircularRevealTransition<T> extends PageRouteBuilder<T> {
  ACUICircularRevealTransition({
    required this.child,
    this.duration = const Duration(milliseconds: 500),
    this.centerAlignment = Alignment.center,
    super.settings,
  }) : super(
         pageBuilder: (context, animation, secondaryAnimation) => child,
         transitionDuration: duration,
         transitionsBuilder: (context, animation, secondaryAnimation, child) {
           return ClipPath(
             clipper: _CircularRevealClipper(
               fraction: animation.value,
               centerAlignment: centerAlignment,
             ),
             child: child,
           );
         },
       );

  final Widget child;
  final Duration duration;
  final Alignment centerAlignment;
}

class _CircularRevealClipper extends CustomClipper<Path> {
  _CircularRevealClipper({
    required this.fraction,
    this.centerAlignment = Alignment.center,
  });

  final double fraction;
  final Alignment centerAlignment;

  @override
  Path getClip(Size size) {
    final center = centerAlignment.alongSize(size);
    final maxRadius = math.sqrt(
      math.pow(size.width, 2) + math.pow(size.height, 2),
    );
    final radius = maxRadius * fraction;

    final path = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));

    return path;
  }

  @override
  bool shouldReclip(_CircularRevealClipper oldClipper) =>
      oldClipper.fraction != fraction;
}

/// 🎪 Helper extension for easy navigation with transitions
extension ACUINavigatorExtension on BuildContext {
  /// Navigate to a new page with a custom transition
  Future<T?> pushWithTransition<T>(
    Widget page, {
    ACUIPageTransitionType type = ACUIPageTransitionType.slide,
    Duration? duration,
    Curve curve = Curves.easeInOut,
  }) {
    return Navigator.of(this).push<T>(
      ACUIPageTransition<T>(
        child: page,
        type: type,
        duration: duration ?? const Duration(milliseconds: 300),
        curve: curve,
      ),
    );
  }

  /// Navigate with circular reveal transition
  Future<T?> pushWithCircularReveal<T>(
    Widget page, {
    Duration? duration,
    Alignment centerAlignment = Alignment.center,
  }) {
    return Navigator.of(this).push<T>(
      ACUICircularRevealTransition<T>(
        child: page,
        duration: duration ?? const Duration(milliseconds: 500),
        centerAlignment: centerAlignment,
      ),
    );
  }

  /// Replace current page with transition
  Future<T?> pushReplacementWithTransition<T, TO>(
    Widget page, {
    ACUIPageTransitionType type = ACUIPageTransitionType.slide,
    TO? result,
  }) {
    return Navigator.of(this).pushReplacement<T, TO>(
      ACUIPageTransition<T>(child: page, type: type),
      result: result,
    );
  }
}
