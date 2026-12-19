part of '../acui_title.dart';

/// Resolved colors and typography for a title variant.
class _TitleStyle {
  const _TitleStyle({
    required this.fontSize,
    required this.front,
    required this.back,
    required this.fold,
    required this.text,
  });

  final double fontSize;
  final Color front;
  final Color back;
  final Color fold;
  final Color text;

  factory _TitleStyle.resolve(ACUITitle widget) {
    final f = switch (widget.size) {
      ACUITitleSize.small => 14.0,
      ACUITitleSize.middle => 20.0,
      ACUITitleSize.large => 28.0,
    };
    final tone = widget.islandColor;
    return _TitleStyle(
      fontSize: f,
      front: widget.frontColor ?? tone?.solid ?? ACUIReferenceColors.titleGreen,
      back:
          widget.backColor ??
          (tone != null
              ? acuiDarken(tone.solid, 0.16)
              : ACUIReferenceColors.titleGreenBack),
      fold:
          widget.foldColor ??
          (tone != null
              ? acuiDarken(tone.solid, 0.48)
              : ACUIReferenceColors.titleGreenFold),
      text: widget.textColor ?? tone?.onSolid ?? ACUIReferenceColors.white,
    );
  }

  TextStyle labelStyle() => TextStyle(
    fontFamily: ACUITextStyles.fontFamily,
    fontFamilyFallback: ACUITextStyles.fontFamilyFallback,
    fontSize: fontSize,
    fontWeight: FontWeight.w900,
    letterSpacing: fontSize * 0.04,
    height: 1,
    color: text,
    shadows: const [
      Shadow(color: Color(0x1A000000), offset: Offset(0, 1), blurRadius: 2),
    ],
  );
}
