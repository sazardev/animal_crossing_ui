import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

/// Scrollable page container that centers its content and adapts its padding
/// and maximum width to the available space.
class DemoScroll extends StatelessWidget {
  const DemoScroll({required this.child, this.maxWidth = 1120, super.key});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = constraints.maxWidth < 720
            ? ACUISpacing.md
            : ACUISpacing.xl;
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontal,
            vertical: ACUISpacing.lg,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: child,
            ),
          ),
        );
      },
    );
  }
}

/// Lays out children in a responsive wrapped grid based on available width.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    required this.children,
    this.minItemWidth = 260,
    this.maxColumns = 4,
    this.spacing = ACUISpacing.md,
    super.key,
  });

  final List<Widget> children;
  final double minItemWidth;
  final int maxColumns;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth;
        final columns = ((available + spacing) / (minItemWidth + spacing))
            .floor()
            .clamp(1, maxColumns);
        final itemWidth = (available - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final child in children)
              SizedBox(width: itemWidth, child: child),
          ],
        );
      },
    );
  }
}

/// Standard page heading with title and optional subtitle.
class DemoPageHeader extends StatelessWidget {
  const DemoPageHeader({required this.title, this.subtitle, super.key});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: ACUITextStyles.displaySmall.copyWith(color: theme.textColor),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: ACUISpacing.xs),
          Text(
            subtitle!,
            style: ACUITextStyles.bodyLarge.copyWith(
              color: theme.textSecondaryColor,
            ),
          ),
        ],
      ],
    );
  }
}
