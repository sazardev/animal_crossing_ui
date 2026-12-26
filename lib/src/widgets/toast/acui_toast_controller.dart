import 'package:flutter/widgets.dart';

import '../../feedback/acui_sound.dart';
import '../../feedback/acui_sound_scope.dart';
import 'acui_toast.dart';

/// Global controller that inserts [ACUIToast] overlays anywhere in the app.
class ACUIToastController {
  ACUIToastController._();

  static final ACUIToastController _instance = ACUIToastController._();
  static ACUIToastController get instance => _instance;

  final List<OverlayEntry> _overlays = [];
  BuildContext? _context;

  /// Initialize with an app [context] that has an [Overlay] ancestor.
  void init(BuildContext context) {
    _context = context;
  }

  void showSuccess(
    String message, {
    String? title,
    String? icon,
    Duration? duration,
    ACUIToastPosition position = ACUIToastPosition.bottom,
  }) {
    _showToast(
      message: message,
      type: ACUIToastType.success,
      title: title,
      icon: icon,
      duration: duration,
      position: position,
    );
  }

  void showError(
    String message, {
    String? title,
    String? icon,
    Duration? duration,
    ACUIToastPosition position = ACUIToastPosition.bottom,
  }) {
    _showToast(
      message: message,
      type: ACUIToastType.error,
      title: title,
      icon: icon,
      duration: duration,
      position: position,
    );
  }

  void showWarning(
    String message, {
    String? title,
    String? icon,
    Duration? duration,
    ACUIToastPosition position = ACUIToastPosition.bottom,
  }) {
    _showToast(
      message: message,
      type: ACUIToastType.warning,
      title: title,
      icon: icon,
      duration: duration,
      position: position,
    );
  }

  void showInfo(
    String message, {
    String? title,
    String? icon,
    Duration? duration,
    ACUIToastPosition position = ACUIToastPosition.bottom,
  }) {
    _showToast(
      message: message,
      type: ACUIToastType.info,
      title: title,
      icon: icon,
      duration: duration,
      position: position,
    );
  }

  void _showToast({
    required String message,
    required ACUIToastType type,
    String? title,
    String? icon,
    Duration? duration,
    ACUIToastPosition position = ACUIToastPosition.bottom,
  }) {
    final context = _context;
    if (context == null) {
      // ignore: avoid_print - Diagnostic when no Overlay context is initialized.
      print('ACUIToastController not initialized. Call init() first.');
      return;
    }

    ACUISounds.play(context, _soundForToast(type));
    final overlay = Overlay.of(context);
    late final OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (context) => _ToastOverlay(
        position: position,
        child: ACUIToast(
          message: message,
          type: type,
          title: title,
          icon: icon,
          duration: duration ?? const Duration(seconds: 3),
          position: position,
          onDismiss: () {
            overlayEntry.remove();
            _overlays.remove(overlayEntry);
          },
        ),
      ),
    );
    _overlays.add(overlayEntry);
    overlay.insert(overlayEntry);
  }

  ACUISound _soundForToast(ACUIToastType type) {
    return switch (type) {
      ACUIToastType.success => ACUISound.success,
      ACUIToastType.error => ACUISound.error,
      ACUIToastType.warning => ACUISound.warning,
      ACUIToastType.info => ACUISound.open,
    };
  }

  /// Removes every active toast overlay.
  void clearAll() {
    for (final overlay in _overlays) {
      overlay.remove();
    }
    _overlays.clear();
  }
}

class _ToastOverlay extends StatelessWidget {
  const _ToastOverlay({required this.position, required this.child});

  final ACUIToastPosition position;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        ignoring: false,
        child: Align(alignment: _alignmentFor(position), child: child),
      ),
    );
  }

  Alignment _alignmentFor(ACUIToastPosition position) {
    switch (position) {
      case ACUIToastPosition.top:
        return Alignment.topCenter;
      case ACUIToastPosition.center:
        return Alignment.center;
      case ACUIToastPosition.bottom:
        return Alignment.bottomCenter;
    }
  }
}
