import 'package:flutter/widgets.dart';

import '../../theme/acui_motion.dart';

/// Scale + fade entrance animation (zoom in from 0.92 to 1.0).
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
  late final AnimationController _controller = AnimationController(
    duration: widget.duration,
    vsync: this,
  )..forward();

  late final Animation<double> _scaleAnimation = Tween<double>(
    begin: 0.92,
    end: 1.0,
  ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: ScaleTransition(scale: _scaleAnimation, child: widget.child),
    );
  }
}

/// Simple fade-in animation wrapper.
class ACUIFadeAnimation extends StatefulWidget {
  const ACUIFadeAnimation({
    required this.child,
    this.duration = ACUIAnimations.normal,
    this.curve = ACUIAnimations.easeIn,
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
  late final AnimationController _controller = AnimationController(
    duration: widget.duration,
    vsync: this,
  )..forward();

  late final Animation<double> _opacityAnimation = Tween<double>(
    begin: 0.0,
    end: 1.0,
  ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));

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

/// Slide-in animation wrapper.
class ACUISlideAnimation extends StatefulWidget {
  const ACUISlideAnimation({
    required this.child,
    this.duration = ACUIAnimations.normal,
    this.curve = ACUIAnimations.standard,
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
  late final AnimationController _controller = AnimationController(
    duration: widget.duration,
    vsync: this,
  )..forward();

  late final Animation<Offset> _slideAnimation = Tween<Offset>(
    begin: widget.begin,
    end: widget.end,
  ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));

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
