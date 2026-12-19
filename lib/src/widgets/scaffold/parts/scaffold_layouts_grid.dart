part of '../acui_scaffold.dart';

Widget buildDashboardLayout({
  required ACUIScaffold widget,
  required bool isMobile,
  required bool isTablet,
  required bool isDesktop,
}) {
  final columns =
      widget.dashboardColumns ??
      (isDesktop ? 4 : (isTablet ? 3 : (isMobile ? 2 : 2)));
  final spacing = widget.dashboardSpacing ?? ACUISpacing.md;
  final horizontalPadding = widget.padding?.horizontal ?? ACUISpacing.lg * 2;

  return LayoutBuilder(
    builder: (context, constraints) {
      final availableWidth = constraints.maxWidth.isFinite
          ? constraints.maxWidth
          : MediaQuery.sizeOf(context).width;
      final itemWidth =
          (availableWidth - horizontalPadding - spacing * (columns - 1)) /
          columns;
      return SingleChildScrollView(
        padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.lg),
        child: Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final child in widget.children)
              SizedBox(width: itemWidth, child: child),
          ],
        ),
      );
    },
  );
}

Widget buildGalleryLayout({
  required ACUIScaffold widget,
  required bool isMobile,
  required bool isTablet,
  required bool isDesktop,
}) {
  final columns =
      widget.galleryColumns ??
      (isDesktop ? 5 : (isTablet ? 4 : (isMobile ? 3 : 3)));
  final spacing = widget.gallerySpacing ?? ACUISpacing.sm;
  return GridView.builder(
    padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.lg),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: columns,
      crossAxisSpacing: spacing,
      mainAxisSpacing: spacing,
      childAspectRatio: widget.galleryAspectRatio ?? 1.0,
    ),
    itemCount: widget.children.length,
    itemBuilder: (context, index) => widget.children[index],
  );
}

Widget buildFeedLayout(ACUIScaffold widget) {
  return ListView.separated(
    padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.md),
    itemCount: widget.children.length,
    separatorBuilder: (context, index) =>
        const SizedBox(height: ACUISpacing.md),
    itemBuilder: (context, index) {
      if (index == widget.children.length - 2) {
        final loadMore = widget.feedLoadMoreCallback;
        if (loadMore != null) unawaited(loadMore());
      }
      return widget.children[index];
    },
  );
}
