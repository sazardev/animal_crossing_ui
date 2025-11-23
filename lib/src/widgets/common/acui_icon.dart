import 'package:flutter/widgets.dart';

/// Simple Icon widget to avoid Material dependency
class ACUIIcon extends StatelessWidget {
  const ACUIIcon(this.icon, {this.size, this.color, super.key});

  final IconData icon;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      String.fromCharCode(icon.codePoint),
      style: TextStyle(
        fontFamily: icon.fontFamily,
        package: icon.fontPackage,
        fontSize: size,
        color: color,
        fontFeatures: const [FontFeature.enable('liga')],
      ),
    );
  }
}
