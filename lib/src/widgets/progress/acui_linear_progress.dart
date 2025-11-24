import 'package:flutter/widgets.dart';
import '../../core/acui_app.dart';

/// Horizontal progress bars tracking your tasks, like filling the museum.
///
/// ## What it does
///
/// Displays a horizontal progress bar with rounded ends. Supports both determinate
/// (specific progress value) and indeterminate (animated loading) modes. The filled
/// portion grows from left to right as progress increases.
///
/// ## Contract
///
/// - **value**: Progress value 0.0 to 1.0 (null for indeterminate animation)
/// - **color**: Fill color for progress (defaults to theme primary color)
/// - **backgroundColor**: Track background color (defaults to border color at 30% opacity)
/// - **height**: Bar height in logical pixels (defaults to 8.0)
///
/// Visual specs:
/// - Border radius: height / 2 (fully rounded ends)
/// - Determinate: FractionallySizedBox shows exact progress
/// - Indeterminate: Animated segment slides back and forth
/// - Animation: 1500ms per cycle for indeterminate
///
/// ## Quick start
///
/// ```dart
/// // Determinate progress (50%)
/// ACUILinearProgress(
///   value: 0.5,
/// )
///
/// // Indeterminate loading
/// ACUILinearProgress()
///
/// // Custom styling
/// ACUILinearProgress(
///   value: uploadProgress,
///   color: theme.successColor,
///   backgroundColor: theme.surfaceSecondaryColor,
///   height: 12,
/// )
///
/// // Thick progress bar
/// ACUILinearProgress(
///   value: 0.75,
///   height: 16,
/// )
/// ```
///
/// ## Developer tips
///
/// **Determinate vs indeterminate**: Pass value for known progress, omit for loading:
/// ```dart
/// // Known progress
/// ACUILinearProgress(value: downloadProgress)
///
/// // Unknown progress
/// ACUILinearProgress()
/// ```
///
/// **Clamping**: value is automatically clamped to 0.0-1.0. No need to clamp manually.
///
/// **Performance**: Indeterminate mode uses AnimationController with repeat().
/// Safe to use but avoid dozens simultaneously.
///
/// **Accessibility**: Add semantic labels for progress:
/// ```dart
/// Semantics(
///   label: 'Upload progress: ${(progress * 100).toInt()}%',
///   value: '${(progress * 100).toInt()}',
///   child: ACUILinearProgress(value: progress),
/// )
/// ```
///
/// **Width**: Progress bar expands to fill available width. Wrap in Container or
/// SizedBox to constrain:
/// ```dart
/// SizedBox(
///   width: 200,
///   child: ACUILinearProgress(value: 0.6),
/// )
/// ```
///
/// ## Common patterns
///
/// **Upload/download progress**:
/// ```dart
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   children: [
///     Text('Uploading file...', style: ACUITextStyles.bodyMedium),
///     SizedBox(height: ACUISpacing.sm),
///     ACUILinearProgress(value: uploadProgress),
///     SizedBox(height: ACUISpacing.xs),
///     Text(
///       '${(uploadProgress * 100).toInt()}% complete',
///       style: ACUITextStyles.labelSmall,
///     ),
///   ],
/// )
/// ```
///
/// **Multi-step form progress**:
/// ```dart
/// Column(
///   children: [
///     Row(
///       mainAxisAlignment: MainAxisAlignment.spaceBetween,
///       children: [
///         Text('Step $currentStep of $totalSteps'),
///         Text('${((currentStep / totalSteps) * 100).toInt()}%'),
///       ],
///     ),
///     SizedBox(height: ACUISpacing.sm),
///     ACUILinearProgress(
///       value: currentStep / totalSteps,
///       height: 12,
///     ),
///   ],
/// )
/// ```
///
/// **Loading state**:
/// ```dart
/// if (isLoading)
///   Padding(
///     padding: EdgeInsets.all(ACUISpacing.md),
///     child: Column(
///       children: [
///         ACUILinearProgress(),
///         SizedBox(height: ACUISpacing.sm),
///         Text('Loading...', style: ACUITextStyles.bodySmall),
///       ],
///     ),
///   )
/// ```
///
/// **Collection progress (museum donations)**:
/// ```dart
/// ACUICard(
///   child: Column(
///     crossAxisAlignment: CrossAxisAlignment.start,
///     children: [
///       Row(
///         mainAxisAlignment: MainAxisAlignment.spaceBetween,
///         children: [
///           Text('Fossils', style: ACUITextStyles.titleMedium),
///           Text('$donatedCount/$totalCount'),
///         ],
///       ),
///       SizedBox(height: ACUISpacing.sm),
///       ACUILinearProgress(
///         value: donatedCount / totalCount,
///         color: Colors.brown,
///       ),
///     ],
///   ),
/// )
/// ```
///
/// **Skill level indicators**:
/// ```dart
/// ListView(
///   children: skills.map((skill) {
///     return Padding(
///       padding: EdgeInsets.only(bottom: ACUISpacing.md),
///       child: Column(
///         crossAxisAlignment: CrossAxisAlignment.start,
///         children: [
///           Row(
///             mainAxisAlignment: MainAxisAlignment.spaceBetween,
///             children: [
///               Text(skill.name, style: ACUITextStyles.bodyLarge),
///               Text('Lv ${skill.level}'),
///             ],
///           ),
///           SizedBox(height: ACUISpacing.xs),
///           ACUILinearProgress(
///             value: skill.experience / skill.nextLevelXp,
///             color: skill.color,
///             height: 10,
///           ),
///         ],
///       ),
///     );
///   }).toList(),
/// )
/// ```
///
/// ## Composition
///
/// Works great with:
/// - **Text**: Progress labels and percentages
/// - **ACUICard**: Container for progress displays
/// - **Column**: Stack with labels and details
/// - **ListView**: Multiple progress indicators
///
/// ## Platform notes
///
/// - Uses Stack with FractionallySizedBox for determinate progress
/// - Indeterminate uses AnimationController with SingleTickerProviderStateMixin
/// - Border radius calculated as height / 2 for perfect rounded ends
/// - No platform-specific rendering
/// - Works identically everywhere
///
/// See also: [ACUIProgressIndicator], [ACUILoadingSpinner]
class ACUILinearProgress extends StatelessWidget {
  const ACUILinearProgress({
    this.value,
    this.color,
    this.backgroundColor,
    this.height = 8.0,
    super.key,
  });

  final double? value;
  final Color? color;
  final Color? backgroundColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final effectiveColor = color ?? theme.primaryColor;
    final effectiveBackgroundColor =
        backgroundColor ?? theme.borderColor.withValues(alpha: 0.3);

    return SizedBox(
      height: height,
      child: Stack(
        children: [
          // Background
          Container(
            decoration: BoxDecoration(
              color: effectiveBackgroundColor,
              borderRadius: BorderRadius.circular(height / 2),
            ),
          ),
          // Progress
          if (value != null)
            FractionallySizedBox(
              widthFactor: value!.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: effectiveColor,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
              ),
            )
          else
            _IndeterminateProgress(color: effectiveColor, height: height),
        ],
      ),
    );
  }
}

class _IndeterminateProgress extends StatefulWidget {
  const _IndeterminateProgress({required this.color, required this.height});

  final Color color;
  final double height;

  @override
  State<_IndeterminateProgress> createState() => _IndeterminateProgressState();
}

class _IndeterminateProgressState extends State<_IndeterminateProgress>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return FractionallySizedBox(
          alignment: Alignment(_animation.value, 0),
          widthFactor: 0.3,
          child: Container(
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(widget.height / 2),
            ),
          ),
        );
      },
    );
  }
}
