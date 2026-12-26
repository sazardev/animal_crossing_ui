import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../core/acui_app.dart';
import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import '../../theme/acui_color_utils.dart';
import '../../theme/acui_colors.dart';
import '../../theme/acui_motion.dart';
import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_text_styles.dart';
import '../../theme/acui_theme_data.dart';

part 'parts/switch_parts.dart';
part 'parts/switch_style.dart';

/// An Animal Island toggle switch.
///
/// Rounded pill track with an inset top shadow: warm tan when OFF and leaf
/// green when ON. The flat cream handle carries a 2.5px border and no outer
/// shadow. Supports inner text, loading spinner, keyboard activation and a
/// yellow focus ring.
class ACUISwitch extends StatefulWidget {
  const ACUISwitch({
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.activeBorderColor,
    this.inactiveColor,
    this.inactiveBorderColor,
    this.thumbColor,
    this.width = 52.0,
    this.height = 28.0,
    this.loading = false,
    this.activeText,
    this.inactiveText,
    this.semanticLabel,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;
  final Color? activeBorderColor;
  final Color? inactiveColor;
  final Color? inactiveBorderColor;
  final Color? thumbColor;
  final double width;
  final double height;
  final bool loading;
  final String? activeText;
  final String? inactiveText;
  final String? semanticLabel;

  @override
  State<ACUISwitch> createState() => _ACUISwitchState();
}

class _ACUISwitchState extends State<ACUISwitch>
    with SingleTickerProviderStateMixin {
  bool _hovered = false;
  bool _focused = false;
  late final AnimationController _spinController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  bool get _enabled => widget.onChanged != null && !widget.loading;

  @override
  void initState() {
    super.initState();
    if (widget.loading) _spinController.repeat();
  }

  @override
  void didUpdateWidget(ACUISwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.loading && !_spinController.isAnimating) {
      _spinController.repeat();
    } else if (!widget.loading && _spinController.isAnimating) {
      _spinController.stop();
    }
  }

  @override
  void dispose() {
    _spinController.dispose();
    super.dispose();
  }

  void _toggle() {
    if (!_enabled) return;
    ACUISounds.play(context, ACUISound.toggle);
    widget.onChanged!(!widget.value);
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.space ||
        event.logicalKey == LogicalKeyboardKey.enter) {
      _toggle();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);
    final metrics = _SwitchMetrics.resolve(widget);
    final visuals = _SwitchStyleResolver(
      theme: theme,
      widget: widget,
      metrics: metrics,
      hovered: _hovered && _enabled,
      enabled: _enabled,
    ).resolve();

    final text = widget.value
        ? (widget.activeText ?? '')
        : (widget.inactiveText ?? '');

    final stack = SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: AnimatedContainer(
              duration: ACUIAnimations.normal,
              curve: ACUIAnimations.standard,
              decoration: BoxDecoration(
                color: visuals.trackColor,
                borderRadius: BorderRadius.circular(widget.height / 2),
                border: Border.all(color: visuals.borderColor, width: 2.5),
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(2.5),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(widget.height / 2 - 2.5),
                child: _SwitchInsetShadow(tint: visuals.shadowTint),
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(2.5),
              child: _SwitchInnerText(
                text: text,
                value: widget.value,
                isSmall: metrics.isSmall,
              ),
            ),
          ),
          AnimatedPositioned(
            duration: ACUIAnimations.normal,
            curve: ACUIAnimations.standard,
            left: visuals.handleLeft,
            top: metrics.handleTop,
            width: metrics.handleSize,
            height: metrics.handleSize,
            child: _SwitchHandle(
              color: visuals.handleColor,
              borderColor: visuals.handleBorder,
              loading: widget.loading,
              value: widget.value,
              spinController: _spinController,
            ),
          ),
        ],
      ),
    );

    final focusable = _enabled;
    final opacity = widget.loading
        ? 0.7
        : (widget.onChanged == null ? 0.5 : 1.0);

    return Semantics(
      toggled: widget.value,
      enabled: _enabled,
      label: widget.semanticLabel,
      child: Opacity(
        opacity: opacity,
        child: Focus(
          canRequestFocus: focusable,
          onFocusChange: (focused) => setState(() => _focused = focused),
          onKeyEvent: _handleKey,
          child: MouseRegion(
            cursor: _enabled
                ? SystemMouseCursors.click
                : SystemMouseCursors.basic,
            onEnter: (_) {
              if (!_enabled) return;
              setState(() => _hovered = true);
              ACUISounds.hover(context);
            },
            onExit: (_) => setState(() => _hovered = false),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _enabled ? _toggle : null,
              child: _focused && focusable
                  ? CustomPaint(
                      foregroundPainter: _SwitchFocusRing(
                        color: theme.focusColor,
                        radius: widget.height / 2,
                      ),
                      child: stack,
                    )
                  : stack,
            ),
          ),
        ),
      ),
    );
  }
}

class _SwitchHandle extends StatelessWidget {
  const _SwitchHandle({
    required this.color,
    required this.borderColor,
    required this.loading,
    required this.value,
    required this.spinController,
  });

  final Color color;
  final Color borderColor;
  final bool loading;
  final bool value;
  final AnimationController spinController;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: 2.5),
      ),
      child: loading
          ? AnimatedBuilder(
              animation: spinController,
              builder: (context, _) {
                return Transform.rotate(
                  angle: spinController.value * 6.28318530718,
                  child: SizedBox(
                    width: 11,
                    height: 11,
                    child: CustomPaint(
                      painter: _SwitchSpinnerPainter(
                        color: value
                            ? ACUIColors.success
                            : ACUIColors.borderHover,
                      ),
                    ),
                  ),
                );
              },
            )
          : null,
    );
  }
}
