import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../acui_page_transitions.dart';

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
