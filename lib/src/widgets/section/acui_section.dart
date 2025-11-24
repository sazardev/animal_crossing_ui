import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// A labeled section like organizing your island into different areas.
///
/// ACUISection provides a title, optional description, and content area,
/// making it perfect for settings pages, forms, or any UI that needs clear
/// visual organization with headings.
///
/// ## What it does
///
/// Displays a bold title, optional subtitle/description, optional action button,
/// and the main content area in a vertical layout. Automatically styles text
/// with theme colors.
///
/// ## Contract
///
/// **Required:**
/// - `title`: Section heading text (string)
/// - `content`: Main content widget
///
/// **Optional:**
/// - `description`: Subtitle text below title (string)
/// - `action`: Widget on the right (usually button or link)
/// - `padding`: Vertical padding around section (default: 16px vertical)
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic section
/// ACUISection(
///   title: 'Account Settings',
///   content: Column(
///     children: [
///       ACUITextField(placeholder: 'Username'),
///       SizedBox(height: 8),
///       ACUITextField(placeholder: 'Email'),
///     ],
///   ),
/// )
///
/// // With description
/// ACUISection(
///   title: 'Notifications',
///   description: 'Manage your notification preferences',
///   content: Column(
///     children: [
///       ACUICheckbox(value: _email, onChanged: (v) => setState(() => _email = v)),
///       ACUICheckbox(value: _push, onChanged: (v) => setState(() => _push = v)),
///     ],
///   ),
/// )
///
/// // With action button
/// ACUISection(
///   title: 'Recent Items',
///   action: GestureDetector(
///     onTap: _viewAll,
///     child: Text('View All', style: TextStyle(color: ACUIColors.skyBlue)),
///   ),
///   content: ListView(children: items),
/// )
/// ```
///
/// ## Developer tips
///
/// **Settings pages:** Perfect for grouping related settings:
/// ```dart
/// ListView(
///   children: [
///     ACUISection(
///       title: 'Account',
///       description: 'Your profile information',
///       content: Column(children: accountSettings),
///     ),
///     SizedBox(height: 24),
///     ACUISection(
///       title: 'Privacy',
///       description: 'Control your data',
///       content: Column(children: privacySettings),
///     ),
///   ],
/// )
/// ```
///
/// **Form sections:** Organize long forms:
/// ```dart
/// ACUISection(
///   title: 'Personal Information',
///   content: Column(
///     children: [
///       ACUITextField(placeholder: 'First Name'),
///       SizedBox(height: 8),
///       ACUITextField(placeholder: 'Last Name'),
///       SizedBox(height: 8),
///       ACUITextField(placeholder: 'Email'),
///     ],
///   ),
/// )
/// ```
///
/// ## Common patterns
///
/// **Settings page structure:**
/// ```dart
/// ACUIScaffold(
///   type: ACUIScaffoldType.settings,
///   title: 'Settings',
///   children: [
///     ACUISection(
///       title: 'Account',
///       content: ...,
///     ),
///     ACUISection(
///       title: 'Preferences',
///       content: ...,
///     ),
///   ],
/// )
/// ```
///
/// See also: ACUICard for containerized sections, ACUIExpansionPanel for collapsible sections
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
                          color: themeData.textColor.withValues(alpha: 0.7),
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
