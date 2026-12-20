import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildSliderStories() {
  return WidgetbookComponent(
    name: 'ACUISlider',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: _SliderPlayground(enabled: enabled),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const StorySection(
                    label: 'DEFAULT',
                    child: ACUISlider(value: 0.35, onChanged: _noopDouble),
                  ),
                  const StorySection(
                    label: 'CUSTOM RANGE',
                    child: ACUISlider(
                      value: 50,
                      min: 0,
                      max: 100,
                      onChanged: _noopDouble,
                    ),
                  ),
                  const StorySection(
                    label: 'DISABLED',
                    child: ACUISlider(value: 0.6, onChanged: null),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ],
  );
}

void _noopDouble(double value) {}

class _SliderPlayground extends StatefulWidget {
  const _SliderPlayground({required this.enabled});

  final bool enabled;

  @override
  State<_SliderPlayground> createState() => _SliderPlaygroundState();
}

class _SliderPlaygroundState extends State<_SliderPlayground> {
  double _value = 42;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUISlider(
          value: _value,
          min: 0,
          max: 100,
          semanticLabel: 'Island rating',
          onChanged: widget.enabled
              ? (value) => setState(() => _value = value)
              : null,
        ),
        const SizedBox(height: 12),
        StoryCaption('Value: ${_value.round()}'),
      ],
    );
  }
}

WidgetbookComponent buildStarRatingStories() {
  return WidgetbookComponent(
    name: 'ACUIStarRating',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final maxStars = context.knobs.int.slider(
            label: 'Max stars',
            initialValue: 5,
            min: 3,
            max: 7,
          );
          final starSize = context.knobs.double.slider(
            label: 'Star size',
            initialValue: 30,
            min: 20,
            max: 42,
            divisions: 11,
            precision: 0,
          );
          final allowHalfStars = context.knobs.boolean(
            label: 'Allow half stars',
            initialValue: true,
          );
          final showFace = context.knobs.boolean(
            label: 'Show faces',
            initialValue: true,
          );
          final enabled = context.knobs.boolean(
            label: 'Enabled',
            initialValue: true,
          );
          return StoryCanvas(
            child: _StarRatingPlayground(
              maxStars: maxStars,
              starSize: starSize,
              allowHalfStars: allowHalfStars,
              showFace: showFace,
              enabled: enabled,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                StorySection(
                  label: 'EMPTY',
                  child: ACUIStarRating(rating: 0, onRatingChanged: (_) {}),
                ),
                StorySection(
                  label: 'HALF STAR',
                  child: ACUIStarRating(
                    rating: 2.5,
                    allowHalfStars: true,
                    onRatingChanged: (_) {},
                  ),
                ),
                StorySection(
                  label: 'FULL',
                  child: ACUIStarRating(rating: 5, onRatingChanged: (_) {}),
                ),
                const StorySection(
                  label: 'READ ONLY',
                  child: ACUIStarRating(rating: 4),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _StarRatingPlayground extends StatefulWidget {
  const _StarRatingPlayground({
    required this.maxStars,
    required this.starSize,
    required this.allowHalfStars,
    required this.showFace,
    required this.enabled,
  });

  final int maxStars;
  final double starSize;
  final bool allowHalfStars;
  final bool showFace;
  final bool enabled;

  @override
  State<_StarRatingPlayground> createState() => _StarRatingPlaygroundState();
}

class _StarRatingPlaygroundState extends State<_StarRatingPlayground> {
  double _rating = 3;

  @override
  void didUpdateWidget(covariant _StarRatingPlayground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_rating > widget.maxStars) {
      _rating = widget.maxStars.toDouble();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIStarRating(
          rating: _rating,
          maxStars: widget.maxStars,
          starSize: widget.starSize,
          allowHalfStars: widget.allowHalfStars,
          showFace: widget.showFace,
          onRatingChanged: widget.enabled
              ? (value) => setState(() => _rating = value)
              : null,
        ),
        const SizedBox(height: 16),
        StoryCaption(
          'Rating: ${_rating.toStringAsFixed(1)} / ${widget.maxStars}',
        ),
      ],
    );
  }
}
