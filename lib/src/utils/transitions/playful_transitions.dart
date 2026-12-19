part of '../acui_page_transitions.dart';

Widget? _buildPlayfulPageTransition(
  ACUIPageTransitionType type,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
  Curve curve,
) {
  switch (type) {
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
              CurvedAnimation(parent: animation, curve: Curves.easeInOutCubic),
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
          turns: Tween<double>(begin: 0.1, end: 0.0).animate(elasticAnimation),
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
            turns: Tween<double>(begin: 0.25, end: 0.0).animate(partyAnimation),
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
    default:
      return null;
  }
}
