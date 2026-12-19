part of '../acui_loading_spinner.dart';

class _SpinnerLoading extends StatelessWidget {
  const _SpinnerLoading({
    required this.controller,
    required this.color,
    required this.size,
    required this.strokeWidth,
  });

  final AnimationController controller;
  final Color color;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) => CustomPaint(
          painter: _LoadingSpinnerPainter(
            progress: controller.value,
            color: color,
            strokeWidth: strokeWidth,
          ),
        ),
      ),
    );
  }
}

class _DotsLoading extends StatelessWidget {
  const _DotsLoading({
    required this.controller,
    required this.color,
    required this.size,
  });

  final AnimationController controller;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size / 2,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          return AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              final progress = (controller.value + index * 0.2) % 1.0;
              final offset = math.sin(progress * math.pi * 2) * size / 4;
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: size / 8),
                child: Transform.translate(
                  offset: Offset(0, -offset.abs()),
                  child: Container(
                    width: size / 4,
                    height: size / 4,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}

class _TypingLoading extends StatelessWidget {
  const _TypingLoading({
    required this.controller,
    required this.color,
    required this.text,
  });

  final AnimationController controller;
  final Color color;
  final String? text;

  @override
  Widget build(BuildContext context) {
    final message = text ?? 'Loading...';
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final visibleLength = (message.length * controller.value).floor();
        final displayText = message.substring(0, visibleLength);
        final showCursor = (controller.value * 10).floor().isEven;
        return Text(
          '$displayText${showCursor ? '|' : ''}',
          style: ACUITextStyles.bodyLarge.copyWith(color: color),
        );
      },
    );
  }
}

class _FallingLettersLoading extends StatelessWidget {
  const _FallingLettersLoading({
    required this.controller,
    required this.color,
    required this.size,
    required this.text,
  });

  final AnimationController controller;
  final Color color;
  final double size;
  final String? text;

  @override
  Widget build(BuildContext context) {
    final message = text ?? 'Loading';
    return SizedBox(
      height: size * 1.5,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(message.length, (index) {
          return AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              final progress = (controller.value + index * 0.1) % 1.0;
              final yOffset = math.sin(progress * math.pi) * size;
              final opacity = 1.0 - progress * 0.5;
              return Transform.translate(
                offset: Offset(0, yOffset),
                child: Opacity(
                  opacity: opacity.clamp(0.3, 1.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Text(
                      message[index],
                      style: ACUITextStyles.headlineMedium.copyWith(
                        color: color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}

class _LeafLoading extends StatelessWidget {
  const _LeafLoading({
    required this.controller,
    required this.color,
    required this.size,
  });

  final AnimationController controller;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final phase = math.sin(controller.value * math.pi * 2);
        return Transform.scale(
          scale: 1.0 + phase * 0.2,
          child: Transform.rotate(
            angle: phase * 0.1,
            child: SizedBox(
              width: size,
              height: size,
              child: CustomPaint(painter: _LeafPainter(color: color)),
            ),
          ),
        );
      },
    );
  }
}

class _BellsLoading extends StatelessWidget {
  const _BellsLoading({
    required this.controller,
    required this.color,
    required this.size,
  });

  final AnimationController controller;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size * 1.2,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(3, (index) {
          return AnimatedBuilder(
            animation: controller,
            builder: (context, child) {
              final progress = (controller.value + index * 0.15) % 1.0;
              final bounce = (math.sin(progress * math.pi * 2) * size / 3)
                  .abs();
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: size / 12),
                child: Transform.translate(
                  offset: Offset(0, -bounce),
                  child: CustomPaint(
                    size: Size(size / 2.5, size / 2.5),
                    painter: _BellPainter(color: color),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
