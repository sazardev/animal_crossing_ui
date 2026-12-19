import 'package:flutter/widgets.dart';

Path buildIslandBlobPath(Size size) {
  final unit = _parseBlobPath();
  final matrix = Matrix4.diagonal3Values(size.width, size.height, 1);
  return unit.transform(matrix.storage);
}

Path _parseBlobPath() {
  const data =
      'M0.501,0.005 L0.501,0.005 L0.523,0.005 L0.549,0.006 '
      'C0.704,0.01,0.796,0.017,0.825,0.027 L0.827,0.028 '
      'C0.872,0.045,0.939,0.044,0.978,0.17 '
      'C1,0.254,1,0.365,0.99,0.505 L0.988,0.513 '
      'C0.979,0.558,0.971,0.598,0.965,0.633 '
      'C0.956,0.689,0.979,0.77,0.964,0.865 '
      'C0.953,0.928,0.921,0.966,0.869,0.979 '
      'C0.821,0.986,0.773,0.992,0.726,0.995 L0.712,0.996 '
      'L0.694,0.997 C0.648,1,0.586,1,0.507,1 L0.501,1 L0.464,1 '
      'C0.385,1,0.325,0.998,0.283,0.995 '
      'C0.234,0.992,0.184,0.987,0.133,0.979 '
      'C0.081,0.966,0.05,0.928,0.039,0.865 '
      'C0.023,0.77,0.047,0.689,0.037,0.633 '
      'C0.031,0.595,0.023,0.552,0.013,0.505 '
      'C-0.006,0.365,-0.002,0.254,0.024,0.17 '
      'C0.064,0.045,0.13,0.045,0.174,0.028 L0.175,0.028 '
      'C0.204,0.017,0.303,0.009,0.474,0.005 L0.501,0.005 Z';
  final tokens = RegExp(
    r'[MLCZ]|-?\d*\.?\d+',
    caseSensitive: false,
  ).allMatches(data).map((m) => m.group(0)!).toList();
  final path = Path();
  var i = 0;
  double next() => double.parse(tokens[i++]);
  String command = '';
  while (i < tokens.length) {
    final token = tokens[i];
    if (RegExp(r'^[MLCZ]$', caseSensitive: false).hasMatch(token)) {
      command = token.toUpperCase();
      i++;
      if (command == 'Z') {
        path.close();
        continue;
      }
    }
    switch (command) {
      case 'M':
        path.moveTo(next(), next());
        command = 'L';
      case 'L':
        path.lineTo(next(), next());
      case 'C':
        final x1 = next();
        final y1 = next();
        final x2 = next();
        final y2 = next();
        final x3 = next();
        final y3 = next();
        path.cubicTo(x1, y1, x2, y2, x3, y3);
      default:
        i++;
    }
  }
  return path;
}

/// Paints a checkmark along a normalized `(2,8.36) -> (6.23,12) -> (13,2)` path.
