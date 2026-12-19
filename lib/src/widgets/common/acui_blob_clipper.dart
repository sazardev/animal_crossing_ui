import 'package:flutter/widgets.dart';

import '../../utils/acui_painters.dart';

/// Clips a widget to the organic Animal Island blob shape used by game modals.
class ACUIBlobClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => buildIslandBlobPath(size);

  @override
  bool shouldReclip(ACUIBlobClipper oldClipper) => false;
}
