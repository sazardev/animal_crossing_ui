import 'package:flutter/widgets.dart';

import '../../theme/acui_palette.dart';
import '../tag/acui_tag.dart';

/// Legacy chip widget, now backed by the Animal Island [ACUITag] design.
///
/// Existing parameters (`label`, `onDeleted`, `backgroundColor`, `textColor`,
/// `deleteIconColor`, `padding`) continue to work.
class ACUIChip extends StatelessWidget {
  const ACUIChip({
    required this.label,
    this.onDeleted,
    this.backgroundColor,
    this.textColor,
    this.deleteIconColor,
    this.padding,
    this.variant = ACUITagVariant.soft,
    this.size = ACUITagSize.medium,
    this.islandColor,
    this.onTap,
    super.key,
  });

  final Widget label;
  final VoidCallback? onDeleted;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? deleteIconColor;
  final EdgeInsets? padding;
  final ACUITagVariant variant;
  final ACUITagSize size;
  final ACUIIslandColor? islandColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ACUITag(
      label: label,
      variant: variant,
      size: size,
      islandColor: islandColor,
      closable: onDeleted != null,
      onClose: onDeleted,
      onTap: onTap,
      backgroundColor: backgroundColor,
      textColor: textColor,
    );
  }
}
