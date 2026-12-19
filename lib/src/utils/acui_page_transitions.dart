import 'dart:math' as math;

import 'package:flutter/widgets.dart';

export 'transitions/acui_circular_reveal.dart';

part 'transitions/basic_transitions.dart';
part 'transitions/playful_transitions.dart';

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
    switch (type) {
      case ACUIPageTransitionType.slide:
      case ACUIPageTransitionType.fade:
      case ACUIPageTransitionType.scale:
      case ACUIPageTransitionType.rotation:
      case ACUIPageTransitionType.slideUp:
      case ACUIPageTransitionType.zoom:
      case ACUIPageTransitionType.slideFade:
      case ACUIPageTransitionType.bounce:
      case ACUIPageTransitionType.starSpin:
      case ACUIPageTransitionType.floatingBalloon:
      case ACUIPageTransitionType.fallingLeaf:
        return _buildBasicPageTransition(
          type,
          animation,
          secondaryAnimation,
          child,
          curve,
        )!;
      default:
        return _buildPlayfulPageTransition(
              type,
              animation,
              secondaryAnimation,
              child,
              curve,
            ) ??
            FadeTransition(
              opacity: CurvedAnimation(parent: animation, curve: curve),
              child: child,
            );
    }
  }
}
