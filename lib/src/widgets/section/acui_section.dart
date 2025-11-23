import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A section widget with title, description, and content.
/// Perfect for organizing UI into clear, labeled sections with Animal Crossing style.
class ACUISection extends StatelessWidget {
  const ACUISection({
    required this.title,
    required this.content,
    this.description,
    this.action,
    this.padding,
    super.key,
  });

  final String title;
  final String? description;
  final Widget content;
  final Widget? action;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final themeData = ACUITheme.of(context);

    return Padding(
      padding: padding ?? const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with title and optional action
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: themeData.textColor,
                      ),
                    ),

                    // Description
                    if (description != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        description!,
                        style: TextStyle(
                          fontSize: 14,
                          color: themeData.textColor.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Optional action widget
              if (action != null) ...[const SizedBox(width: 16), action!],
            ],
          ),

          // Content
          const SizedBox(height: 16),
          content,
        ],
      ),
    );
  }
}
