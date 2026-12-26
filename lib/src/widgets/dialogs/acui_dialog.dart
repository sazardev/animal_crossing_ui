import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../core/acui_modal_route.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_theme_data.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_motion.dart';
import 'acui_modal_parts.dart';

/// Opens an Animal Crossing style dialog route with fade + zoom-in entrance.
Future<T?> showACUIDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  Color? barrierColor,
}) {
  return showACUIModal<T>(
    context: context,
    builder: builder,
    barrierDismissible: barrierDismissible,
    barrierColor: barrierColor,
  );
}

/// Visual variant of [ACUIDialog].
enum ACUIDialogVariant {
  /// Organic blob silhouette (`#animal-modal-clip`) — the signature game modal.
  game,

  /// Classic 22px rounded rectangle dialog with warm drop shadow.
  rounded,
}

/// An Animal Island modal dialog.
///
/// Cream parchment panel, 28px bold brown title, 20px semibold muted-brown
/// body text and pill footer buttons. The default [ACUIDialogVariant.game]
/// uses the organic blob clip-path through [ACUIModalSurface].
class ACUIDialog extends StatelessWidget {
  const ACUIDialog({
    this.title,
    this.content,
    this.actions = const [],
    this.padding,
    this.backgroundColor,
    this.width = 520,
    this.variant = ACUIDialogVariant.game,
    this.onClose,
    this.showCloseButton = true,
    super.key,
  });

  final Widget? title;
  final Widget? content;
  final List<Widget> actions;
  final EdgeInsets? padding;
  final Color? backgroundColor;
  final double width;
  final ACUIDialogVariant variant;
  final VoidCallback? onClose;
  final bool showCloseButton;

  bool get _isGame => variant == ACUIDialogVariant.game;

  EdgeInsets get _effectivePadding =>
      padding ??
      (_isGame
          ? const EdgeInsets.fromLTRB(48, 44, 48, 32)
          : const EdgeInsets.fromLTRB(35, 36, 35, 25));

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: ACUIModalSurface(
          gameShape: _isGame,
          backgroundColor: backgroundColor ?? theme.contentColor,
          padding: _effectivePadding,
          maxWidth: width,
          maxHeight: MediaQuery.sizeOf(context).height * 0.86,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(theme),
              if (content != null)
                Flexible(
                  child: SingleChildScrollView(child: _buildBody(theme)),
                ),
              if (actions.isNotEmpty) _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ACUIThemeData theme) {
    final showHeader = title != null || (showCloseButton && onClose != null);
    if (!showHeader) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Expanded(
            child: title == null
                ? const SizedBox.shrink()
                : DefaultTextStyle(
                    style: ACUITextStyles.headlineLarge.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                      color: theme.bodyTextColor,
                    ),
                    child: title!,
                  ),
          ),
          if (showCloseButton && onClose != null)
            ACUIDialogCloseButton(onTap: onClose!),
        ],
      ),
    );
  }

  Widget _buildBody(ACUIThemeData theme) {
    return Padding(
      padding: EdgeInsets.only(bottom: actions.isNotEmpty ? 20 : 0),
      child: DefaultTextStyle(
        style: ACUITextStyles.bodyLarge.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          height: 1.6,
          color: theme.textMutedColor,
        ),
        child: content!,
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: EdgeInsets.only(top: content == null ? 20 : 0),
      child: Wrap(
        alignment: WrapAlignment.end,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final action in actions)
            Row(mainAxisSize: MainAxisSize.min, children: [action]),
        ],
      ),
    );
  }
}

/// Close button for [ACUIDialog] headers (32px circle with hover, keyboard
/// activation, focus ring and an accessible "Close" label).
class ACUIDialogCloseButton extends StatefulWidget {
  const ACUIDialogCloseButton({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  State<ACUIDialogCloseButton> createState() => _ACUIDialogCloseButtonState();
}

class _ACUIDialogCloseButtonState extends State<ACUIDialogCloseButton> {
  bool _hovered = false;
  bool _focused = false;

  void _activate() {
    ACUISounds.play(context, ACUISound.close);
    widget.onTap();
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.space) {
      _activate();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    Widget button = AnimatedContainer(
      duration: ACUIAnimations.normal,
      curve: ACUIAnimations.standard,
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _hovered
            ? ACUIColors.textBody.withValues(alpha: 0.10)
            : ACUIReferenceColors.transparent,
        shape: BoxShape.circle,
      ),
      child: ExcludeSemantics(
        child: Text(
          '×',
          style: TextStyle(
            fontFamily: ACUITextStyles.fontFamily,
            fontSize: 24,
            fontWeight: FontWeight.w600,
            height: 1,
            color: ACUIColors.textBody.withValues(alpha: _hovered ? 1 : 0.6),
          ),
        ),
      ),
    );
    if (_focused) {
      button = CustomPaint(
        foregroundPainter: _DialogCloseFocusRing(color: theme.primaryColor),
        child: button,
      );
    }
    return Semantics(
      button: true,
      label: 'Close',
      child: Focus(
        onFocusChange: (focused) => setState(() => _focused = focused),
        onKeyEvent: _handleKey,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) {
            setState(() => _hovered = true);
            ACUISounds.hover(context);
          },
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _activate,
            child: button,
          ),
        ),
      ),
    );
  }
}

class _DialogCloseFocusRing extends CustomPainter {
  const _DialogCloseFocusRing({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(
      size.center(Offset.zero),
      size.width / 2 + 2,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_DialogCloseFocusRing oldDelegate) =>
      oldDelegate.color != color;
}
