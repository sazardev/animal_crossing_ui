import 'package:flutter/widgets.dart';
import '../theme/acui_spacing.dart';

/// 🏗️ Layout presets for common patterns!
///
/// Building your island (app) has never been easier! These presets
/// give you ready-made layouts for common scenarios. Just like how
/// Tom Nook has house layout templates! 🏠
class ACUILayouts {
  ACUILayouts._();

  /// 📱 Form layout - perfect for registration, login, settings!
  ///
  /// Creates a nice vertical column with consistent spacing.
  /// All your form fields will look organized and cozy!
  ///
  /// Example:
  /// ```dart
  /// ACUILayouts.form(
  ///   children: [
  ///     ACUITextField(placeholder: 'Island Name'),
  ///     ACUITextField(placeholder: 'Resident Representative'),
  ///     ACUIButton(onPressed: () {}, child: Text('Create Island!')),
  ///   ],
  /// );
  /// ```
  static Widget form({
    required List<Widget> children,
    EdgeInsets? padding,
    double spacing = ACUISpacing.md,
  }) {
    return Padding(
      padding: padding ?? const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: _buildWithSpacing(children, spacing),
      ),
    );
  }

  /// 🎴 Card grid - perfect for inventories, catalogs, shops!
  ///
  /// Shows items in a nice grid, like your furniture catalog!
  ///
  /// Example:
  /// ```dart
  /// ACUILayouts.cardGrid(
  ///   itemCount: furniture.length,
  ///   columns: 3,
  ///   itemBuilder: (context, index) {
  ///     return ACUICard(child: Text(furniture[index]));
  ///   },
  /// );
  /// ```
  static Widget cardGrid({
    required int itemCount,
    required IndexedWidgetBuilder itemBuilder,
    int columns = 2,
    double spacing = ACUISpacing.md,
    EdgeInsets? padding,
  }) {
    return Padding(
      padding: padding ?? const EdgeInsets.all(ACUISpacing.lg),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          crossAxisSpacing: spacing,
          mainAxisSpacing: spacing,
        ),
        itemCount: itemCount,
        itemBuilder: itemBuilder,
      ),
    );
  }

  /// 📋 List with sections - perfect for settings, menus!
  ///
  /// Creates organized sections with headers, like your settings menu!
  ///
  /// Example:
  /// ```dart
  /// ACUILayouts.sectionedList(
  ///   sections: [
  ///     ACUILayoutSection(
  ///       title: 'Island Settings',
  ///       items: [
  ///         ACUIListTile(title: Text('Island Name')),
  ///         ACUIListTile(title: Text('Island Tune')),
  ///       ],
  ///     ),
  ///   ],
  /// );
  /// ```
  static Widget sectionedList({
    required List<ACUILayoutSection> sections,
    EdgeInsets? padding,
  }) {
    return SingleChildScrollView(
      padding: padding ?? const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final section in sections) ...[
            if (section.title != null) ...[
              Padding(
                padding: const EdgeInsets.only(
                  left: ACUISpacing.sm,
                  bottom: ACUISpacing.xs,
                  top: ACUISpacing.lg,
                ),
                child: Text(
                  section.title!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
            ...section.items,
            if (section != sections.last)
              const SizedBox(height: ACUISpacing.md),
          ],
        ],
      ),
    );
  }

  /// 🎯 Center content - perfect for empty states, loading screens!
  ///
  /// Centers your content both horizontally and vertically.
  /// Like when you place that perfect centerpiece in your house!
  static Widget centered({required Widget child, EdgeInsets? padding}) {
    return Center(
      child: Padding(
        padding: padding ?? const EdgeInsets.all(ACUISpacing.xl),
        child: child,
      ),
    );
  }

  /// 🌊 Scrollable content - perfect for long pages!
  ///
  /// Makes any content scrollable with nice padding.
  /// Your content can flow like the ocean around your island!
  static Widget scrollable({
    required List<Widget> children,
    EdgeInsets? padding,
    double spacing = ACUISpacing.md,
  }) {
    return SingleChildScrollView(
      padding: padding ?? const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: _buildWithSpacing(children, spacing),
      ),
    );
  }

  /// 🎨 Custom column with spacing helper
  static List<Widget> _buildWithSpacing(List<Widget> children, double spacing) {
    if (children.isEmpty) return [];

    final result = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      result.add(children[i]);
      if (i < children.length - 1) {
        result.add(SizedBox(height: spacing));
      }
    }
    return result;
  }

  /// 🎪 Hero header - perfect for profile pages, detail views!
  ///
  /// Creates a big header section with optional background.
  /// Like the big view when you talk to special characters!
  static Widget heroHeader({
    required Widget content,
    Color? backgroundColor,
    double height = 200,
    EdgeInsets? padding,
  }) {
    return Container(
      height: height,
      color: backgroundColor,
      padding: padding ?? const EdgeInsets.all(ACUISpacing.xl),
      child: Center(child: content),
    );
  }
}

/// 📑 A section for sectioned lists
class ACUILayoutSection {
  const ACUILayoutSection({required this.items, this.title});

  final String? title;
  final List<Widget> items;
}
