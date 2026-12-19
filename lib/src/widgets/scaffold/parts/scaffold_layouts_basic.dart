part of '../acui_scaffold.dart';

Widget _primaryContent(ACUIScaffold widget) =>
    widget.child ?? Column(children: widget.children);

EdgeInsets _defaultPadding(ACUIScaffold widget) =>
    widget.padding ?? const EdgeInsets.all(ACUISpacing.lg);

Widget buildSimpleLayout(ACUIScaffold widget) {
  return SingleChildScrollView(
    padding: _defaultPadding(widget),
    child: _primaryContent(widget),
  );
}

Widget buildFormLayout(ACUIScaffold widget) {
  return Center(
    child: SingleChildScrollView(
      padding: _defaultPadding(widget),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: widget.formMaxWidth ?? 500.0),
        child: ACUICard(
          padding: widget.formPadding ?? const EdgeInsets.all(ACUISpacing.lg),
          child: _primaryContent(widget),
        ),
      ),
    ),
  );
}

Widget buildListLayout(ACUIScaffold widget) {
  return ListView.separated(
    padding: _defaultPadding(widget),
    itemCount: widget.children.length,
    separatorBuilder: (context, index) =>
        const SizedBox(height: ACUISpacing.sm),
    itemBuilder: (context, index) => widget.children[index],
  );
}

Widget buildSettingsLayout(ACUIScaffold widget) {
  return SingleChildScrollView(
    padding: _defaultPadding(widget),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final child in widget.children)
          Padding(
            padding: const EdgeInsets.only(bottom: ACUISpacing.md),
            child: child,
          ),
      ],
    ),
  );
}
