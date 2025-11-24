import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../common/acui_svg_icon.dart';

/// An expandable panel like opening your inventory to see all items.
///
/// ACUIExpansionPanel provides a header that can be tapped to reveal or hide
/// content below. Perfect for FAQs, settings groups, or any collapsible sections.
/// Smooth 200ms animations make expanding/collapsing feel natural.
///
/// ## What it does
///
/// Displays a tappable header with title, optional subtitle, and a rotating
/// arrow icon. When tapped, content area expands or collapses with animation.
/// Callbacks notify when expansion state changes.
///
/// ## Contract
///
/// **Required:**
/// - `title`: Header text (string)
/// - `content`: Collapsible content widget
///
/// **Optional:**
/// - `subtitle`: Secondary text below title (string)
/// - `initiallyExpanded`: Start expanded (default: false)
/// - `onExpansionChanged`: Callback when expanded/collapsed (receives bool)
///
/// **Behavior:**
/// - Tapping header toggles expansion
/// - Arrow icon rotates 180° when expanding
/// - Content animates in/out over 200ms
/// - Smooth easeInOut curve
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic expansion panel
/// ACUIExpansionPanel(
///   title: 'Frequently Asked Questions',
///   content: Text('Answers go here...'),
/// )
///
/// // With subtitle
/// ACUIExpansionPanel(
///   title: 'Advanced Settings',
///   subtitle: 'For power users',
///   content: Column(
///     children: [
///       ACUISwitch(value: _debug, onChanged: (v) => setState(() => _debug = v)),
///       ACUISwitch(value: _verbose, onChanged: (v) => setState(() => _verbose = v)),
///     ],
///   ),
/// )
///
/// // Initially expanded
/// ACUIExpansionPanel(
///   title: 'Important Information',
///   initiallyExpanded: true,
///   content: Text('This starts expanded'),
/// )
///
/// // With callback
/// ACUIExpansionPanel(
///   title: 'Details',
///   content: YourContent(),
///   onExpansionChanged: (expanded) {
///     print('Panel is now ${expanded ? "open" : "closed"}');
///   },
/// )
/// ```
///
/// ## Developer tips
///
/// **FAQ sections:** Perfect for collapsible Q&A:
/// ```dart
/// Column(
///   children: [
///     ACUIExpansionPanel(
///       title: 'How do I reset my password?',
///       content: Text('Go to Settings > Account > Reset Password'),
///     ),
///     SizedBox(height: 8),
///     ACUIExpansionPanel(
///       title: 'How do I delete my account?',
///       content: Text('Contact support at help@example.com'),
///     ),
///     SizedBox(height: 8),
///     ACUIExpansionPanel(
///       title: 'Is my data secure?',
///       content: Text('Yes, we use industry-standard encryption...'),
///     ),
///   ],
/// )
/// ```
///
/// **Settings groups:** Organize related settings:
/// ```dart
/// ListView(
///   children: [
///     ACUIExpansionPanel(
///       title: 'Notifications',
///       subtitle: '3 options',
///       content: Column(
///         children: [
///           ACUICheckbox(value: _email, onChanged: _toggleEmail),
///           ACUICheckbox(value: _push, onChanged: _togglePush),
///           ACUICheckbox(value: _sms, onChanged: _toggleSMS),
///         ],
///       ),
///     ),
///     SizedBox(height: 8),
///     ACUIExpansionPanel(
///       title: 'Privacy',
///       subtitle: '2 options',
///       content: Column(
///         children: [
///           ACUISwitch(value: _analytics, onChanged: _toggleAnalytics),
///           ACUISwitch(value: _tracking, onChanged: _toggleTracking),
///         ],
///       ),
///     ),
///   ],
/// )
/// ```
///
/// **Controlled expansion:** Expand/collapse programmatically by changing key:
/// ```dart
/// // Force rebuild with new initiallyExpanded value
/// ACUIExpansionPanel(
///   key: ValueKey(_forceExpanded),
///   title: 'Details',
///   initiallyExpanded: _forceExpanded,
///   content: YourContent(),
/// )
///
/// // Later: change _forceExpanded and call setState
/// ```
///
/// **Performance:** Uses SingleTickerProviderStateMixin for animation - efficient.
/// Safe to use many panels in a list.
///
/// ## Common patterns
///
/// **Expandable list items:**
/// ```dart
/// ListView.builder(
///   itemCount: items.length,
///   itemBuilder: (context, index) {
///     final item = items[index];
///     return Padding(
///       padding: EdgeInsets.symmetric(vertical: 4),
///       child: ACUIExpansionPanel(
///         title: item.title,
///         subtitle: item.subtitle,
///         content: Padding(
///           padding: EdgeInsets.all(16),
///           child: Text(item.details),
///         ),
///       ),
///     );
///   },
/// )
/// ```
///
/// **Multi-level expansion:** Nest panels for deep hierarchies:
/// ```dart
/// ACUIExpansionPanel(
///   title: 'Category 1',
///   content: Column(
///     children: [
///       ACUIExpansionPanel(
///         title: 'Subcategory 1.1',
///         content: Text('Details...'),
///       ),
///       ACUIExpansionPanel(
///         title: 'Subcategory 1.2',
///         content: Text('Details...'),
///       ),
///     ],
///   ),
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUICard`: Wrap panels in cards for elevation
/// - `ACUISection`: Use panels within sections
/// - `ACUIScaffold`: Build FAQ or settings screens
///
/// ## Platform notes
///
/// - **All platforms:** Smooth animations work consistently
/// - **Touch:** Entire header is tappable for easy interaction
/// - **Accessibility:** Title and subtitle readable by screen readers
///
/// See also: ACUISection for always-visible labeled sections
class ACUIExpansionPanel extends StatefulWidget {
  const ACUIExpansionPanel({
    required this.title,
    required this.content,
    this.subtitle,
    this.initiallyExpanded = false,
    this.onExpansionChanged,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget content;
  final bool initiallyExpanded;
  final ValueChanged<bool>? onExpansionChanged;

  @override
  State<ACUIExpansionPanel> createState() => _ACUIExpansionPanelState();
}

class _ACUIExpansionPanelState extends State<ACUIExpansionPanel>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  late Animation<double> _iconRotation;
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _iconRotation = Tween<double>(
      begin: 0.0,
      end: 0.5,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    if (_isExpanded) {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
      widget.onExpansionChanged?.call(_isExpanded);
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeData = ACUITheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: themeData.surfaceColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Header
          GestureDetector(
            onTap: _toggleExpansion,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Title and subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: themeData.textColor,
                          ),
                        ),
                        if (widget.subtitle != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            widget.subtitle!,
                            style: TextStyle(
                              fontSize: 14,
                              color: themeData.textColor.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  // Expand/collapse icon
                  RotationTransition(
                    turns: _iconRotation,
                    child: ACUISvgIcon(
                      'arrow_down',
                      size: 20,
                      color: themeData.textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Expanded content
          SizeTransition(
            sizeFactor: _expandAnimation,
            axisAlignment: -1.0,
            child: Container(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: widget.content,
            ),
          ),
        ],
      ),
    );
  }
}
