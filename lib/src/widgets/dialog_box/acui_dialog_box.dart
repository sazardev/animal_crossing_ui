import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_spacing.dart';
import '../../utils/acui_border_radius.dart';

/// Text animation speeds for typing effect.
enum TextSpeed { slow, normal, fast }

/// Character dialog boxes with classic Animal Crossing typing animation.
///
/// ## What it does
///
/// Displays text with letter-by-letter typing animation, just like character dialogs
/// in Animal Crossing. Includes optional character name display, blinking cursor,
/// and configurable typing speed. Perfect for story-driven UI or tutorial messages.
///
/// ## Contract
///
/// - **message**: The text to display with typing animation (required)
/// - **character**: Optional character name shown above message
/// - **characterColor**: Color for character name (defaults to theme primary)
/// - **textSpeed**: Animation speed from TextSpeed enum (defaults to normal)
/// - **onComplete**: Optional callback when typing finishes
/// - **backgroundColor**: Dialog background (defaults to theme surface color)
/// - **textColor**: Message text color (defaults to theme text color)
/// - **showCursor**: Whether to show blinking cursor during typing (defaults to true)
///
/// Text speed timing (per character):
/// - slow: 80ms per character
/// - normal: 50ms per character
/// - fast: 30ms per character
///
/// Animation details:
/// - Uses AnimationController for timing
/// - Cursor blinks at 5Hz (toggles every 100ms)
/// - Calls onComplete when animation reaches 100%
/// - Border radius: ACUIBorderRadius.lg
/// - Padding: ACUISpacing.lg all sides
///
/// ## Quick start
///
/// ```dart
/// // Basic dialog
/// ACUIDialogBox(
///   message: 'Welcome to the island!',
/// )
///
/// // Character dialog
/// ACUIDialogBox(
///   character: 'Tom Nook',
///   message: 'Looking to make some bells, eh?',
///   onComplete: () => print('Dialog finished'),
/// )
///
/// // Fast typing
/// ACUIDialogBox(
///   message: 'Quick message here!',
///   textSpeed: TextSpeed.fast,
///   showCursor: false,
/// )
///
/// // Custom styling
/// ACUIDialogBox(
///   character: 'Isabelle',
///   characterColor: Colors.orange,
///   message: 'Your island rating has improved!',
///   backgroundColor: theme.primaryColor.withValues(alpha: 0.1),
///   textSpeed: TextSpeed.slow,
/// )
/// ```
///
/// ## Developer tips
///
/// **Performance**: Uses SingleTickerProviderStateMixin with one AnimationController.
/// Each character update triggers setState, so very long messages (1000+ chars) may
/// impact frame rate.
///
/// **Animation duration**: Total duration = message.length × speed multiplier.
/// For "Hello" (5 chars) at normal speed: 5 × 50ms = 250ms total.
///
/// **Skip animation**: Widget doesn't include skip functionality. To add, expose
/// controller completion:
/// ```dart
/// GestureDetector(
///   onTap: () {
///     if (_controller.isAnimating) {
///       _controller.stop();
///       setState(() {
///         _visibleCharacters = widget.message.length;
///         _isComplete = true;
///       });
///       widget.onComplete?.call();
///     }
///   },
///   child: ACUIDialogBox(message: message),
/// )
/// ```
///
/// **Accessibility**: Rapidly changing text can be difficult for screen readers.
/// Consider announcing the full message:
/// ```dart
/// Semantics(
///   label: fullMessage,
///   liveRegion: true,
///   child: ACUIDialogBox(message: fullMessage),
/// )
/// ```
///
/// **Cursor blinking**: Cursor toggles based on `(_controller.value * 10).floor() % 2`.
/// This creates ~5Hz blink rate. Only shows when showCursor is true.
///
/// **Text substring**: Uses String.substring with clamped range. Safe for all
/// message lengths including empty strings.
///
/// ## Common patterns
///
/// **Tutorial sequence**:
/// ```dart
/// class TutorialDialog extends StatefulWidget {
///   @override
///   _TutorialDialogState createState() => _TutorialDialogState();
/// }
///
/// class _TutorialDialogState extends State<TutorialDialog> {
///   int currentStep = 0;
///   final steps = [
///     {'character': 'Tom Nook', 'message': 'Welcome to your new island!'},
///     {'character': 'Tom Nook', 'message': 'Let me show you around...'},
///     {'character': 'Tom Nook', 'message': 'First, collect some materials.'},
///   ];
///
///   @override
///   Widget build(BuildContext context) {
///     if (currentStep >= steps.length) return SizedBox.shrink();
///
///     final step = steps[currentStep];
///     return GestureDetector(
///       onTap: () => setState(() => currentStep++),
///       child: ACUIDialogBox(
///         character: step['character'],
///         message: step['message']!,
///         onComplete: () {
///           // Enable "tap to continue" hint
///         },
///       ),
///     );
///   }
/// }
/// ```
///
/// **Character conversation**:
/// ```dart
/// Column(
///   children: [
///     ACUICard(
///       child: Row(
///         children: [
///           ACUIAvatar(
///             radius: 24,
///             image: AssetImage('assets/tom_nook.png'),
///           ),
///           SizedBox(width: ACUISpacing.md),
///           Expanded(
///             child: ACUIDialogBox(
///               character: 'Tom Nook',
///               message: currentDialog.message,
///               textSpeed: TextSpeed.normal,
///             ),
///           ),
///         ],
///       ),
///     ),
///     SizedBox(height: ACUISpacing.md),
///     if (showChoices)
///       Row(
///         mainAxisAlignment: MainAxisAlignment.end,
///         children: [
///           ACUIButton(
///             label: 'Yes',
///             onPressed: handleYes,
///           ),
///           SizedBox(width: ACUISpacing.sm),
///           ACUIButton(
///             label: 'No',
///             onPressed: handleNo,
///           ),
///         ],
///       ),
///   ],
/// )
/// ```
///
/// **Story narration**:
/// ```dart
/// Stack(
///   children: [
///     // Game scene
///     Image.asset('assets/scene.png'),
///
///     // Dialog overlay at bottom
///     Positioned(
///       bottom: 0,
///       left: 0,
///       right: 0,
///       child: Container(
///         margin: EdgeInsets.all(ACUISpacing.lg),
///         child: ACUIDialogBox(
///           message: storyText,
///           textSpeed: TextSpeed.slow,
///           onComplete: () {
///             setState(() => showContinueButton = true);
///           },
///         ),
///       ),
///     ),
///
///     if (showContinueButton)
///       Positioned(
///         bottom: ACUISpacing.md,
///         right: ACUISpacing.md,
///         child: ACUIButton(
///           label: 'Continue',
///           onPressed: loadNextScene,
///         ),
///       ),
///   ],
/// )
/// ```
///
/// **Achievement notification**:
/// ```dart
/// ACUIDialog(
///   title: 'Achievement Unlocked!',
///   content: Column(
///     mainAxisSize: MainAxisSize.min,
///     children: [
///       Icon(Icons.emoji_events, size: 64, color: theme.warningColor),
///       SizedBox(height: ACUISpacing.md),
///       ACUIDialogBox(
///         message: achievement.description,
///         textSpeed: TextSpeed.fast,
///         showCursor: false,
///       ),
///     ],
///   ),
///   actions: [
///     ACUIButton(
///       label: 'Awesome!',
///       onPressed: () => Navigator.pop(context),
///     ),
///   ],
/// )
/// ```
///
/// **NPC greeting**:
/// ```dart
/// class NPCInteraction extends StatelessWidget {
///   final NPC npc;
///
///   String getGreeting() {
///     final hour = DateTime.now().hour;
///     if (hour < 12) return npc.morningGreeting;
///     if (hour < 18) return npc.afternoonGreeting;
///     return npc.eveningGreeting;
///   }
///
///   @override
///   Widget build(BuildContext context) {
///     return ACUICard(
///       child: Column(
///         crossAxisAlignment: CrossAxisAlignment.start,
///         children: [
///           Row(
///             children: [
///               ACUIAvatar(
///                 radius: 32,
///                 image: AssetImage(npc.avatarPath),
///               ),
///               SizedBox(width: ACUISpacing.md),
///               Text(npc.name, style: ACUITextStyles.titleLarge),
///             ],
///           ),
///           SizedBox(height: ACUISpacing.md),
///           ACUIDialogBox(
///             message: getGreeting(),
///             textSpeed: TextSpeed.normal,
///           ),
///         ],
///       ),
///     );
///   }
/// }
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **ACUICard**: Container for dialog boxes
/// - **ACUIAvatar**: Character portraits
/// - **ACUIButton**: Response options
/// - **ACUIDialog**: Modal character conversations
///
/// ## Platform notes
///
/// - AnimationController requires vsync (SingleTickerProviderStateMixin)
/// - Uses String.substring for character reveal (efficient for most text lengths)
/// - Cursor blink calculated from animation value (no separate timer)
/// - No platform-specific behavior
/// - Works identically on all platforms
/// - Consider using switch expression (Dart 3.0+) for TextSpeed mapping
///
/// See also: [ACUIDialog], [ACUILoadingSpinner], [AnimationController]
class ACUIDialogBox extends StatefulWidget {
  const ACUIDialogBox({
    required this.message,
    this.character,
    this.characterColor,
    this.textSpeed = TextSpeed.normal,
    this.onComplete,
    this.backgroundColor,
    this.textColor,
    this.showCursor = true,
    super.key,
  });

  final String message;
  final String? character;
  final Color? characterColor;
  final TextSpeed textSpeed;
  final VoidCallback? onComplete;
  final Color? backgroundColor;
  final Color? textColor;
  final bool showCursor;

  @override
  State<ACUIDialogBox> createState() => _ACUIDialogBoxState();
}

class _ACUIDialogBoxState extends State<ACUIDialogBox>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _visibleCharacters = 0;
  bool _isComplete = false;

  @override
  void initState() {
    super.initState();
    final duration = _getDuration();
    _controller = AnimationController(duration: duration, vsync: this)
      ..addListener(() {
        final newVisible = (widget.message.length * _controller.value).floor();
        if (newVisible != _visibleCharacters) {
          setState(() {
            _visibleCharacters = newVisible;
          });
        }
        if (_controller.value >= 1.0 && !_isComplete) {
          _isComplete = true;
          widget.onComplete?.call();
        }
      });

    _controller.forward();
  }

  Duration _getDuration() {
    final baseSpeed = switch (widget.textSpeed) {
      TextSpeed.slow => 80,
      TextSpeed.normal => 50,
      TextSpeed.fast => 30,
    };
    return Duration(milliseconds: widget.message.length * baseSpeed);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveBackgroundColor =
        widget.backgroundColor ?? theme.surfaceColor;
    final effectiveTextColor = widget.textColor ?? theme.textColor;
    final effectiveCharacterColor = widget.characterColor ?? theme.primaryColor;

    final visibleText = widget.message.substring(
      0,
      _visibleCharacters.clamp(0, widget.message.length),
    );

    final showCursor =
        widget.showCursor && (_controller.value * 10).floor() % 2 == 0;

    return Container(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(ACUIBorderRadius.lg),
        border: Border.all(
          color: theme.primaryColor.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.character != null) ...[
            Text(
              widget.character!,
              style: ACUITextStyles.titleMedium.copyWith(
                color: effectiveCharacterColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: ACUISpacing.sm),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '$visibleText${showCursor && !_isComplete ? '▌' : ''}',
                  style: ACUITextStyles.bodyLarge.copyWith(
                    color: effectiveTextColor,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
