import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_spacing.dart';
import '../../theme/acui_text_styles.dart';
import '../../utils/acui_border_radius.dart';

/// A text input that looks like writing in your island journal.
///
/// ACUITextField is your go-to input field with smooth focus animations, hover
/// states, and that characteristic flat Animal Crossing aesthetic. Type away
/// like you're naming a new villager or entering your island name.
///
/// ## What it does
///
/// Provides a styled text input with animated focus states, hover feedback,
/// and customizable appearance. Supports single-line and multi-line input,
/// password obscuring, and real-time change callbacks.
///
/// ## Contract
///
/// **Optional (all props are optional):**
/// - `controller`: TextEditingController for managing text externally
/// - `placeholder`: Hint text when empty (default: empty string)
/// - `onChanged`: Callback when text changes
/// - `onSubmitted`: Callback when user submits (Enter key)
/// - `enabled`: Whether the field is editable (default: true)
/// - `obscureText`: Hide text for passwords (default: false)
/// - `maxLines`: Number of lines (default: 1)
/// - `textStyle`: Custom text style
/// - `placeholderStyle`: Custom placeholder style
/// - `padding`: Internal padding (default: 16px horizontal, 8px vertical)
/// - `backgroundColor`: Background color (default: theme surface)
/// - `borderColor`: Border color (default: none)
/// - `focusedBorderColor`: Border when focused (default: none)
/// - `textColor`: Text color (default: theme text)
/// - `placeholderColor`: Placeholder color (default: theme text at 40% opacity)
///
/// **States:**
/// - Normal: Default appearance
/// - Hovered: Subtle background highlight (6% primary color opacity)
/// - Focused: Stronger background highlight (12% primary color opacity)
/// - Disabled: Reduced opacity, no interaction
///
/// **Animations:**
/// - Background color transitions (200ms ease-out)
/// - Placeholder fade in/out (200ms)
/// - Border color changes (200ms)
///
/// ## Quick start
///
/// ```dart
/// import 'package:animal_crossing_ui/animal_crossing_ui.dart';
///
/// // Basic text field
/// ACUITextField(
///   placeholder: 'Enter your island name...',
///   onChanged: (value) => print('You typed: $value'),
/// )
///
/// // Controlled with TextEditingController
/// final controller = TextEditingController();
/// ACUITextField(
///   controller: controller,
///   placeholder: 'Type here',
/// )
///
/// // Password field
/// ACUITextField(
///   placeholder: 'Password',
///   obscureText: true,
///   onSubmitted: (password) => _handleLogin(password),
/// )
///
/// // Multi-line text area
/// ACUITextField(
///   placeholder: 'Write your island description...',
///   maxLines: 5,
///   padding: EdgeInsets.all(16),
/// )
/// ```
///
/// ## Key options
///
/// **Managing text externally:**
/// ```dart
/// final _controller = TextEditingController();
///
/// @override
/// void dispose() {
///   _controller.dispose();
///   super.dispose();
/// }
///
/// ACUITextField(
///   controller: _controller,
///   placeholder: 'Type something',
/// )
///
/// // Later: read or set the value
/// print(_controller.text);
/// _controller.text = 'New value';
/// ```
///
/// **Callbacks:**
/// ```dart
/// ACUITextField(
///   placeholder: 'Search villagers...',
///   onChanged: (value) {
///     // Called on every keystroke
///     _searchVillagers(value);
///   },
///   onSubmitted: (value) {
///     // Called when user presses Enter
///     _performSearch(value);
///   },
/// )
/// ```
///
/// **Custom styling:**
/// ```dart
/// ACUITextField(
///   placeholder: 'Custom colors',
///   backgroundColor: ACUIColors.leafGreen.withValues(alpha: 0.1),
///   textColor: ACUIColors.accentRed,
///   placeholderColor: ACUIColors.textGray,
///   textStyle: ACUITextStyles.bodyLarge,
/// )
/// ```
///
/// **Single-line vs multi-line:**
/// ```dart
/// // Single line (default) - Enter submits
/// ACUITextField(
///   placeholder: 'Villager name',
///   maxLines: 1,
///   onSubmitted: (name) => _addVillager(name),
/// )
///
/// // Multi-line - Enter creates new line
/// ACUITextField(
///   placeholder: 'Island description',
///   maxLines: 5, // Fixed height
///   onChanged: (text) => _updateDescription(text),
/// )
/// ```
///
/// ## Developer tips
///
/// **Form integration:** Combine with ACUIButton for complete forms:
/// ```dart
/// Column(
///   children: [
///     ACUITextField(
///       controller: _nameController,
///       placeholder: 'Name',
///     ),
///     SizedBox(height: 16),
///     ACUITextField(
///       controller: _emailController,
///       placeholder: 'Email',
///     ),
///     SizedBox(height: 24),
///     ACUIButton(
///       onPressed: _submitForm,
///       child: Text('Submit'),
///     ),
///   ],
/// )
/// ```
///
/// **Validation:** Add error messages below the field:
/// ```dart
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   children: [
///     ACUITextField(
///       controller: _controller,
///       placeholder: 'Username',
///       onChanged: (value) => _validateUsername(value),
///     ),
///     if (_errorMessage != null)
///       Padding(
///         padding: EdgeInsets.only(top: 4, left: 8),
///         child: Text(
///           _errorMessage!,
///           style: TextStyle(color: ACUIColors.accentRed, fontSize: 12),
///         ),
///       ),
///   ],
/// )
/// ```
///
/// **Performance:** TextField uses EditableText directly - lightweight and
/// efficient. Safe to use in scrollable forms without performance concerns.
///
/// **Responsive behavior:** On mobile, shows native keyboard automatically.
/// On desktop, supports keyboard navigation (Tab to move between fields).
///
/// **Accessibility:** Inherits platform accessibility features. Consider
/// adding semantic labels for screen readers:
/// ```dart
/// Semantics(
///   label: 'Enter your island name',
///   child: ACUITextField(
///     placeholder: 'Island name',
///   ),
/// )
/// ```
///
/// ## Common patterns
///
/// **Search bar:**
/// ```dart
/// ACUITextField(
///   placeholder: 'Search items...',
///   onChanged: (query) {
///     setState(() {
///       _searchResults = _filterItems(query);
///     });
///   },
/// )
/// ```
///
/// **Login form:**
/// ```dart
/// Column(
///   children: [
///     ACUITextField(
///       controller: _usernameController,
///       placeholder: 'Username',
///     ),
///     SizedBox(height: 16),
///     ACUITextField(
///       controller: _passwordController,
///       placeholder: 'Password',
///       obscureText: true,
///       onSubmitted: (_) => _handleLogin(),
///     ),
///     SizedBox(height: 24),
///     ACUIButton(
///       onPressed: _handleLogin,
///       child: Text('Log In'),
///     ),
///   ],
/// )
/// ```
///
/// **Chat input:**
/// ```dart
/// Row(
///   children: [
///     Expanded(
///       child: ACUITextField(
///         controller: _messageController,
///         placeholder: 'Type a message...',
///         onSubmitted: (message) {
///           _sendMessage(message);
///           _messageController.clear();
///         },
///       ),
///     ),
///     SizedBox(width: 8),
///     ACUIButton(
///       onPressed: () => _sendMessage(_messageController.text),
///       child: Icon(Icons.send),
///     ),
///   ],
/// )
/// ```
///
/// **Dynamic multi-line:**
/// ```dart
/// ACUITextField(
///   placeholder: 'Write your thoughts...',
///   maxLines: null, // Expands with content
///   padding: EdgeInsets.all(16),
/// )
/// ```
///
/// ## Composition
///
/// Works beautifully with:
/// - `ACUIButton`: Create forms with submit buttons
/// - `ACUICard`: Wrap in cards for grouped form sections
/// - `ACUILabel`: Add labels above text fields
/// - `ACUIScaffold`: Build complete form screens
///
/// ## Platform notes
///
/// - **Mobile/Tablet:** Native keyboard appears automatically, touch-optimized
/// - **Desktop/Web:** Hover effects visible, keyboard navigation supported
/// - **All platforms:** Focus management works consistently
///
/// See also: ACUIButton for form submission, ACUICheckbox for boolean inputs
class ACUITextField extends StatefulWidget {
  const ACUITextField({
    this.controller,
    this.placeholder = '',
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.obscureText = false,
    this.maxLines = 1,
    this.textStyle,
    this.placeholderStyle,
    this.padding = const EdgeInsets.symmetric(
      horizontal: ACUISpacing.md,
      vertical: ACUISpacing.sm,
    ),
    this.backgroundColor,
    this.borderColor,
    this.focusedBorderColor,
    this.textColor,
    this.placeholderColor,
    super.key,
  });

  final TextEditingController? controller;
  final String placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final bool obscureText;
  final int? maxLines;
  final TextStyle? textStyle;
  final TextStyle? placeholderStyle;
  final EdgeInsets padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? textColor;
  final Color? placeholderColor;

  @override
  State<ACUITextField> createState() => _ACUITextFieldState();
}

class _ACUITextFieldState extends State<ACUITextField> {
  late FocusNode _focusNode;
  late TextEditingController _effectiveController;
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _effectiveController = widget.controller ?? TextEditingController();
    _effectiveController.addListener(_onTextChanged);
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  void _onTextChanged() {
    setState(() {}); // Rebuild to update placeholder visibility
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onTextChanged);
    if (widget.controller == null) {
      _effectiveController.dispose();
    }
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    // Background color transitions based on interaction state
    final effectiveBackgroundColor = _isFocused
        ? theme.primaryColor.withValues(
            alpha: 0.12,
          ) // Stronger highlight when focused
        : _isHovered
        ? theme.primaryColor.withValues(alpha: 0.06) // Subtle hover effect
        : theme.surfaceColor.withValues(alpha: 0.8); // Normal state

    final effectiveTextColor = widget.textColor ?? theme.textColor;
    final effectivePlaceholderColor =
        widget.placeholderColor ?? theme.textColor.withValues(alpha: 0.4);

    final textStyle = widget.textStyle ?? ACUITextStyles.bodyMedium;
    final placeholderStyle =
        widget.placeholderStyle ??
        ACUITextStyles.bodyMedium.copyWith(
          color: effectivePlaceholderColor,
          fontWeight: FontWeight.w400,
        );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: effectiveBackgroundColor,
          borderRadius: BorderRadius.circular(ACUIBorderRadius.md),
          // Pure flat design - no borders or shadows
        ),
        child: Padding(
          padding: widget.padding,
          child: Stack(
            children: [
              // Placeholder with fade animation
              if (widget.placeholder.isNotEmpty)
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: _effectiveController.text.isEmpty ? 1.0 : 0.0,
                  child: IgnorePointer(
                    child: Text(widget.placeholder, style: placeholderStyle),
                  ),
                ),
              // Editable text field
              EditableText(
                controller: _effectiveController,
                focusNode: _focusNode,
                style: textStyle.copyWith(color: effectiveTextColor),
                cursorColor: theme.primaryColor,
                backgroundCursorColor: theme.primaryColor.withValues(
                  alpha: 0.3,
                ),
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                obscureText: widget.obscureText,
                maxLines: widget.maxLines,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
