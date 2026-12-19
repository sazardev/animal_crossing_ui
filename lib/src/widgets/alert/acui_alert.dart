import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../core/acui_modal_route.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';
import '../dialogs/acui_modal_parts.dart';

/// Shows an Animal Crossing confirm alert with the shared fade + zoom route.
Future<bool?> showACUIAlert({
  required BuildContext context,
  required String title,
  required String message,
  String confirmText = 'OK',
  String? cancelText,
  Color? confirmColor,
  Color? cancelColor,
}) {
  return showACUIModal<bool>(
    context: context,
    barrierDismissible: false,
    barrierLabel: 'Alert',
    builder: (context) => ACUIAlert(
      title: title,
      message: message,
      confirmText: confirmText,
      cancelText: cancelText,
      confirmColor: confirmColor,
      cancelColor: cancelColor,
    ),
  );
}

/// A compact confirm alert in the cream blob-modal style with a yellow primary
/// confirm button and an outlined cancel button.
class ACUIAlert extends StatelessWidget {
  const ACUIAlert({
    required this.title,
    required this.message,
    this.confirmText = 'OK',
    this.cancelText,
    this.confirmColor,
    this.cancelColor,
    super.key,
  });

  final String title;
  final String message;
  final String confirmText;
  final String? cancelText;
  final Color? confirmColor;
  final Color? cancelColor;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ACUIModalSurface(
          backgroundColor: theme.contentColor,
          padding: const EdgeInsets.fromLTRB(42, 40, 42, 30),
          maxWidth: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _AlertTexts(title: title, message: message, theme: theme),
              const SizedBox(height: 24),
              _AlertActions(
                confirmText: confirmText,
                cancelText: cancelText,
                confirmColor: confirmColor,
                cancelColor: cancelColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AlertTexts extends StatelessWidget {
  const _AlertTexts({
    required this.title,
    required this.message,
    required this.theme,
  });

  final String title;
  final String message;
  final ACUIThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: ACUITextStyles.headlineMedium.copyWith(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: theme.bodyTextColor,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          message,
          textAlign: TextAlign.center,
          style: ACUITextStyles.bodyLarge.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            height: 1.55,
            color: theme.textMutedColor,
          ),
        ),
      ],
    );
  }
}

class _AlertActions extends StatelessWidget {
  const _AlertActions({
    required this.confirmText,
    required this.cancelText,
    required this.confirmColor,
    required this.cancelColor,
  });

  final String confirmText;
  final String? cancelText;
  final Color? confirmColor;
  final Color? cancelColor;

  @override
  Widget build(BuildContext context) {
    final confirmTextColor = confirmColor == null
        ? null
        : acuiForegroundOn(
            confirmColor!,
            light: ACUIReferenceColors.white,
          );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (cancelText != null) ...[
          Flexible(
            child: ACUIModalButton(
              label: cancelText!,
              color: cancelColor,
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ),
          const SizedBox(width: 12),
        ],
        Flexible(
          child: ACUIModalButton(
            label: confirmText,
            primary: true,
            color: confirmColor,
            textColor: confirmTextColor,
            borderColor: confirmColor,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ),
      ],
    );
  }
}
