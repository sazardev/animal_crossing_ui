import 'package:flutter/widgets.dart';

import '../../theme/acui_reference_tokens.dart';
import '../../theme/acui_motion.dart';

/// Shows [drawer] sliding in from the left with a soft scrim.
Future<void> showACUIDrawer({
  required BuildContext context,
  required Widget drawer,
  bool barrierDismissible = true,
  Color? barrierColor,
}) {
  return Navigator.of(context).push(
    PageRouteBuilder<void>(
      opaque: false,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? ACUIReferenceColors.drawerMask,
      pageBuilder: (context, animation, secondaryAnimation) {
        return _DrawerOverlay(animation: animation, child: drawer);
      },
    ),
  );
}

class _DrawerOverlay extends StatelessWidget {
  const _DrawerOverlay({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: ACUIAnimations.drawer,
    );
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: const SizedBox.expand(),
          ),
        ),
        SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(-1, 0),
            end: Offset.zero,
          ).animate(curved),
          child: GestureDetector(onTap: () {}, child: child),
        ),
      ],
    );
  }
}
