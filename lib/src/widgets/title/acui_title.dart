import 'package:flutter/widgets.dart';

import '../../theme/acui_color_utils.dart';
import '../../theme/acui_palette.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';

part 'parts/title_layer.dart';
part 'parts/title_painters.dart';
part 'parts/title_ribbon.dart';
part 'parts/title_style.dart';
part 'parts/title_tab.dart';

/// Size of [ACUITitle]: font sizes 14 / 20 / 28.
enum ACUITitleSize { small, middle, large }

/// Visual style of [ACUITitle].
enum ACUITitleVariant {
  /// Swallowtail ribbon with folded corners (the signature game title).
  ribbon,

  /// Double-layer paper with an offset backing sheet.
  layer,

  /// Folded-corner notepad tab.
  tab,
}

/// A 900-weight Animal Island title with ribbon, layered-paper or folded-tab
/// silhouettes. Colors align with the shared island palette.
class ACUITitle extends StatelessWidget {
  const ACUITitle(
    this.title, {
    this.size = ACUITitleSize.middle,
    this.variant = ACUITitleVariant.ribbon,
    this.islandColor,
    this.frontColor,
    this.backColor,
    this.foldColor,
    this.textColor,
    super.key,
  });

  final String title;
  final ACUITitleSize size;
  final ACUITitleVariant variant;
  final ACUIIslandColor? islandColor;
  final Color? frontColor;
  final Color? backColor;
  final Color? foldColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final style = _TitleStyle.resolve(this);
    switch (variant) {
      case ACUITitleVariant.ribbon:
        return _TitleRibbon(title: title, style: style);
      case ACUITitleVariant.layer:
        return _TitleLayer(title: title, style: style);
      case ACUITitleVariant.tab:
        return _TitleTab(title: title, style: style);
    }
  }
}
