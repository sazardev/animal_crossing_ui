import 'package:flutter/widgets.dart';

/// Animation utilities for Animal Crossing UI with playful, bouncy animations
class ACUIAnimations {
  ACUIAnimations._();

  /// Gentle bounce curve for a playful feel
  static const Curve bounceIn = Curves.easeOutBack;
  static const Curve bounceOut = Curves.easeInBack;

  /// Smooth ease curves
  static const Curve easeIn = Curves.easeIn;
  static const Curve easeOut = Curves.easeOut;
  static const Curve easeInOut = Curves.easeInOut;

  /// Standard duration values
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 350);
  static const Duration verySlow = Duration(milliseconds: 500);
}

/// A widget that animates its scale with a bounce effect
class ACUIBounceAnimation extends StatefulWidget {
  const ACUIBounceAnimation({
    required this.child,
    this.duration = ACUIAnimations.normal,
    this.curve = ACUIAnimations.bounceIn,
    super.key,
  });

  final Widget child;
  final Duration duration;
  final Curve curve;

  @override
  State<ACUIBounceAnimation> createState() => _ACUIBounceAnimationState();
}

class _ACUIBounceAnimationState extends State<ACUIBounceAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(scale: _scaleAnimation, child: widget.child);
  }
}

/// A widget that animates its opacity with a fade effect
class ACUIFadeAnimation extends StatefulWidget {
  const ACUIFadeAnimation({
    required this.child,
    this.duration = ACUIAnimations.normal,
    this.curve = Curves.easeIn,
    super.key,
  });

  final Widget child;
  final Duration duration;
  final Curve curve;

  @override
  State<ACUIFadeAnimation> createState() => _ACUIFadeAnimationState();
}

class _ACUIFadeAnimationState extends State<ACUIFadeAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(opacity: _opacityAnimation, child: widget.child);
  }
}

/// A widget that animates its position with a slide effect
class ACUISlideAnimation extends StatefulWidget {
  const ACUISlideAnimation({
    required this.child,
    this.duration = ACUIAnimations.normal,
    this.curve = Curves.easeOut,
    this.begin = const Offset(0, 0.2),
    this.end = Offset.zero,
    super.key,
  });

  final Widget child;
  final Duration duration;
  final Curve curve;
  final Offset begin;
  final Offset end;

  @override
  State<ACUISlideAnimation> createState() => _ACUISlideAnimationState();
}

class _ACUISlideAnimationState extends State<ACUISlideAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _slideAnimation = Tween<Offset>(
      begin: widget.begin,
      end: widget.end,
    ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(position: _slideAnimation, child: widget.child);
  }
}
