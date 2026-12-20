import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';

/// Shared scrollable canvas used by every use case.
///
/// Fills the preview area with the active ACUI background, keeps content
/// readable on narrow viewports and aligns stories to the top center.
class StoryCanvas extends StatelessWidget {
  const StoryCanvas({
    required this.child,
    this.maxWidth = 720,
    this.padding = const EdgeInsets.all(ACUISpacing.lg),
    super.key,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return SizedBox.expand(
      child: ColoredBox(
        color: theme.backgroundColor,
        child: SingleChildScrollView(
          padding: padding,
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: SizedBox(width: double.infinity, child: child),
            ),
          ),
        ),
      ),
    );
  }
}

/// Titled group used to structure a story with several examples.
class StorySection extends StatelessWidget {
  const StorySection({required this.label, required this.child, super.key});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: ACUITextStyles.labelLarge.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: theme.textMutedColor,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

/// Spacing wrap for rows of component variants.
class StoryWrap extends StatelessWidget {
  const StoryWrap({
    required this.children,
    this.spacing = 12,
    this.runSpacing = 12,
    this.alignment = WrapAlignment.start,
    super.key,
  });

  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final WrapAlignment alignment;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: spacing,
      runSpacing: runSpacing,
      alignment: alignment,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: children,
    );
  }
}

/// Small supporting text for story descriptions and value readouts.
class StoryCaption extends StatelessWidget {
  const StoryCaption(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Text(
      text,
      style: ACUITextStyles.bodySmall.copyWith(
        color: theme.textMutedColor,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
