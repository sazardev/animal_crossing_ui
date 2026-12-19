part of '../acui_card.dart';

/// Resolved surface colors and border for a card variant.
class _CardVisual {
  const _CardVisual({
    required this.background,
    required this.foreground,
    required this.border,
    required this.borderWidth,
    required this.isPattern,
    required this.isDashed,
    required this.primaryDot,
    required this.secondaryDot,
  });

  final Color background;
  final Color foreground;
  final Color border;
  final double borderWidth;
  final bool isPattern;
  final bool isDashed;
  final Color primaryDot;
  final Color secondaryDot;

  factory _CardVisual.resolve({
    required ACUICard widget,
    required ACUIThemeData theme,
  }) {
    switch (widget.variant) {
      case ACUICardVariant.pattern:
        final tone = widget.islandColor;
        return _CardVisual(
          background:
              widget.color ?? tone?.patternBackground ?? theme.contentColor,
          foreground: tone?.patternText ?? theme.bodyTextColor,
          border:
              widget.borderColor ??
              tone?.patternBorder ??
              ACUIReferenceColors.cardPatternBorder,
          borderWidth: 1.5,
          isPattern: true,
          isDashed: false,
          primaryDot:
              tone?.patternDotPrimary ??
              ACUIReferenceColors.cardPatternBorder.withValues(alpha: 0.15),
          secondaryDot:
              tone?.patternDotSecondary ??
              ACUIReferenceColors.cardPatternBorder.withValues(alpha: 0.10),
        );
      case ACUICardVariant.dashed:
        return _CardVisual(
          background: widget.color ?? ACUIReferenceColors.cardDashedBackground,
          foreground: theme.bodyTextColor,
          border: widget.borderColor ?? ACUIReferenceColors.cardDashedBorder,
          borderWidth: 2,
          isPattern: false,
          isDashed: true,
          primaryDot: ACUIReferenceColors.transparent,
          secondaryDot: ACUIReferenceColors.transparent,
        );
      case ACUICardVariant.standard:
        final tone = widget.islandColor;
        return _CardVisual(
          background: widget.color ?? tone?.solid ?? theme.contentColor,
          foreground: tone?.onSolid ?? theme.bodyTextColor,
          border: widget.borderColor ?? ACUIReferenceColors.transparent,
          borderWidth: widget.borderColor != null ? 2 : 0,
          isPattern: false,
          isDashed: false,
          primaryDot: ACUIReferenceColors.transparent,
          secondaryDot: ACUIReferenceColors.transparent,
        );
    }
  }
}
