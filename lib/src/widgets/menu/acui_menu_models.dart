import 'package:flutter/widgets.dart';

/// A single entry of [ACUIMenu].
class ACUIMenuItem<T> {
  const ACUIMenuItem({
    required this.label,
    required this.value,
    this.onTap,
    this.leading,
    this.trailing,
  });

  final String label;
  final T value;
  final VoidCallback? onTap;
  final Widget? leading;
  final Widget? trailing;
}
