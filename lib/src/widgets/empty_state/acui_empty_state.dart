import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// An empty state widget for showing when there's no content.
/// Follows Animal Crossing flat design - simple, friendly, and playful.
class ACUIEmptyState extends StatelessWidget {
  const ACUIEmptyState({
    required this.message,
    this.title,
    this.icon,
    this.action,
    this.actionLabel,
    super.key,
  });

  final String message;
  final String? title;
  final Widget? icon;
  final VoidCallback? action;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            if (icon != null) ...[
              SizedBox(width: 80, height: 80, child: icon),
              const SizedBox(height: 24),
            ],

            // Title
            if (title != null) ...[
              Text(
                title!,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: theme.textColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
            ],

            // Message
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                color: theme.textColor.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),

            // Action button
            if (action != null && actionLabel != null) ...[
              const SizedBox(height: 24),
              GestureDetector(
                onTap: action,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    actionLabel!,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: theme.textColor,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
