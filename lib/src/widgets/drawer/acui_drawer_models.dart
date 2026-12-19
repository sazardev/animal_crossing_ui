import 'package:flutter/widgets.dart';

/// Data model for a drawer row.
class ACUIDrawerItem {
  const ACUIDrawerItem({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.isSelected = false,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isSelected;
}

/// A titled group of [ACUIDrawerItem]s with an optional divider.
class ACUIDrawerSection {
  const ACUIDrawerSection({
    required this.items,
    this.title,
    this.showDivider = true,
  });

  final String? title;
  final List<ACUIDrawerItem> items;
  final bool showDivider;
}
