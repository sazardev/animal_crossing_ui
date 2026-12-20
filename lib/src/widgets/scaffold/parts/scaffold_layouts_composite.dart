part of '../acui_scaffold.dart';

Widget buildSplitLayout({
  required ACUIScaffold widget,
  required bool isMobile,
}) {
  if (isMobile) return buildSimpleLayout(widget);
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (widget.sidebarContent != null) ...[
        SizedBox(
          width: widget.sidebarWidth ?? 280.0,
          child: widget.sidebarContent,
        ),
        const SizedBox(width: ACUISpacing.md),
      ],
      Expanded(
        child: SingleChildScrollView(
          padding: _defaultPadding(widget),
          child: _primaryContent(widget),
        ),
      ),
    ],
  );
}

Widget buildChatLayout(ACUIScaffold widget) {
  return Column(
    children: [
      if (widget.chatHeaderBuilder != null) widget.chatHeaderBuilder!(),
      Expanded(
        child: ListView.builder(
          padding: widget.padding ?? const EdgeInsets.all(ACUISpacing.md),
          reverse: true,
          itemCount: widget.children.length,
          itemBuilder: (context, index) =>
              widget.children[widget.children.length - 1 - index],
        ),
      ),
      if (widget.chatInputBuilder != null) widget.chatInputBuilder!(),
    ],
  );
}

Widget buildDrawerLayout({
  required ACUIScaffold widget,
  required bool isDrawerOpen,
  required VoidCallback onCloseDrawer,
}) {
  return Stack(
    children: [
      SingleChildScrollView(
        padding: _defaultPadding(widget),
        child: _primaryContent(widget),
      ),
      if (isDrawerOpen && widget.drawer != null)
        Positioned.fill(
          child: GestureDetector(
            onTap: onCloseDrawer,
            child: ColoredBox(
              color: ACUIReferenceColors.dialogMask,
              child: Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(onTap: () {}, child: widget.drawer),
              ),
            ),
          ),
        ),
    ],
  );
}

Widget buildScaffoldContent({
  required BuildContext context,
  required ACUIScaffold widget,
  required bool isMobile,
  required bool isTablet,
  required bool isDesktop,
  required bool isDrawerOpen,
  required VoidCallback onCloseDrawer,
}) {
  Widget content;
  switch (widget.type) {
    case ACUIScaffoldType.simple:
      content = buildSimpleLayout(widget);
    case ACUIScaffoldType.withDrawer:
      content = buildDrawerLayout(
        widget: widget,
        isDrawerOpen: isDrawerOpen,
        onCloseDrawer: onCloseDrawer,
      );
    case ACUIScaffoldType.dashboard:
      content = buildDashboardLayout(
        widget: widget,
        isMobile: isMobile,
        isTablet: isTablet,
        isDesktop: isDesktop,
      );
    case ACUIScaffoldType.form:
      content = buildFormLayout(widget);
    case ACUIScaffoldType.list:
      content = buildListLayout(widget);
    case ACUIScaffoldType.split:
      content = buildSplitLayout(widget: widget, isMobile: isMobile);
    case ACUIScaffoldType.gallery:
      content = buildGalleryLayout(
        widget: widget,
        isMobile: isMobile,
        isTablet: isTablet,
        isDesktop: isDesktop,
      );
    case ACUIScaffoldType.chat:
      content = buildChatLayout(widget);
    case ACUIScaffoldType.feed:
      content = buildFeedLayout(widget);
    case ACUIScaffoldType.settings:
      content = buildSettingsLayout(widget);
  }

  if (widget.floatingActionButton != null) {
    content = Stack(
      children: [
        content,
        Positioned(
          right: ACUISpacing.lg,
          bottom: ACUISpacing.lg,
          child: widget.floatingActionButton!,
        ),
      ],
    );
  }
  return content;
}
