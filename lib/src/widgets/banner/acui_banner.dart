import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../common/acui_notice.dart';

/// Semantic type of [ACUIBanner].
enum ACUIBannerType { info, warning, success, error }

/// An inline notification banner in the official reference style: tinted
/// background, 2px colored border, 18px radius, warm colored shadow, circular
/// icon chip and optional dismiss button.
class ACUIBanner extends StatelessWidget {
  const ACUIBanner({
    required this.message,
    this.type = ACUIBannerType.info,
    this.title,
    this.leading,
    this.trailing,
    this.onDismiss,
    super.key,
  });

  final String message;
  final ACUIBannerType type;
  final String? title;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onDismiss;

  ACUINoticeTone get _tone => switch (type) {
    ACUIBannerType.info => ACUINoticeTone.info,
    ACUIBannerType.warning => ACUINoticeTone.warning,
    ACUIBannerType.success => ACUINoticeTone.success,
    ACUIBannerType.error => ACUINoticeTone.error,
  };

  @override
  Widget build(BuildContext context) {
    Widget? trailingWidget = trailing;
    if (trailingWidget == null && onDismiss != null) {
      trailingWidget = _DismissButton(onTap: onDismiss!);
    }
    return ACUINoticeCard(
      tone: _tone,
      title: title,
      message: message,
      icon: leading,
      trailing: trailingWidget,
    );
  }
}

class _DismissButton extends StatefulWidget {
  const _DismissButton({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_DismissButton> createState() => _DismissButtonState();
}

class _DismissButtonState extends State<_DismissButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Semantics(
      button: true,
      label: 'Dismiss',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            ACUISounds.play(context, ACUISound.close);
            widget.onTap();
          },
          child: SizedBox(
            width: 28,
            height: 28,
            child: Center(
              child: AnimatedContainer(
                duration: ACUIAnimations.fast,
                curve: ACUIAnimations.standard,
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _hovered
                      ? theme.bodyTextColor.withValues(alpha: 0.12)
                      : ACUIReferenceColors.transparent,
                  shape: BoxShape.circle,
                ),
                child: ExcludeSemantics(
                  child: Text(
                    '×',
                    style: TextStyle(
                      fontFamily: ACUITextStyles.fontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1,
                      color: theme.bodyTextColor.withValues(
                        alpha: _hovered ? 1 : 0.55,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
