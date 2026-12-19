import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_spacing.dart';
import '../../utils/acui_border_radius.dart';
import 'acui_drawer_models.dart';
import 'parts/drawer_views.dart';

export 'acui_drawer_models.dart';
export 'acui_drawer_overlay.dart';

/// Rounded header block used at the top of [ACUIDrawer].
class ACUIDrawerHeader extends StatelessWidget {
  const ACUIDrawerHeader({
    this.child,
    this.decoration,
    this.padding = const EdgeInsets.all(ACUISpacing.lg),
    this.margin = const EdgeInsets.only(bottom: ACUISpacing.md),
    super.key,
  });

  final Widget? child;
  final BoxDecoration? decoration;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Container(
      width: double.infinity,
      padding: padding,
      margin: margin,
      decoration:
          decoration ??
          BoxDecoration(
            color: theme.secondaryBackgroundColor,
            borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
            border: Border.all(color: theme.borderLightColor, width: 2),
          ),
      child: child,
    );
  }
}

/// Cream parchment drawer/sidebar panel with sections and optional header
/// and footer.
class ACUIDrawer extends StatelessWidget {
  const ACUIDrawer({
    this.header,
    this.sections = const [],
    this.footer,
    this.width = 280,
    this.backgroundColor,
    this.elevation = 0,
    super.key,
  });

  final Widget? header;
  final List<ACUIDrawerSection> sections;
  final Widget? footer;
  final double width;
  final Color? backgroundColor;
  final double elevation;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: backgroundColor ?? theme.contentColor,
        borderRadius: const BorderRadius.horizontal(
          right: Radius.circular(ACUIBorderRadius.drawer),
        ),
        border: Border(
          right: BorderSide(color: theme.borderLightColor, width: 2),
        ),
        boxShadow: elevation > 0
            ? [
                BoxShadow(
                  color: ACUIReferenceColors.drawerShadow.withValues(
                    alpha: 0.18,
                  ),
                  blurRadius: 32,
                  offset: const Offset(12, 0),
                ),
              ]
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ?header,
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: ACUISpacing.md,
                  vertical: ACUISpacing.sm,
                ),
                child: _DrawerSections(sections: sections),
              ),
            ),
            if (footer != null)
              Padding(
                padding: const EdgeInsets.all(ACUISpacing.md),
                child: footer,
              ),
          ],
        ),
      ),
    );
  }
}

class _DrawerSections extends StatelessWidget {
  const _DrawerSections({required this.sections});

  final List<ACUIDrawerSection> sections;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < sections.length; i++) ...[
          DrawerSectionView(section: sections[i]),
          if (i < sections.length - 1 && sections[i].showDivider)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: ACUISpacing.sm),
              child: Container(height: 1, color: theme.borderLightColor),
            ),
        ],
      ],
    );
  }
}
