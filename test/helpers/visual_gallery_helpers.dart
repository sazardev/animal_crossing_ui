import 'dart:io';

import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Manual visual audit helpers. The audit runs only when the external golden
/// directory exists (`/tmp/opencode/shots`), matching the repo docs.
const String visualAuditDir = '/tmp/opencode/shots';

bool get visualAuditEnabled => Directory(visualAuditDir).existsSync();

void visualTest(String description, WidgetTesterCallback callback) {
  testWidgets(description, callback, skip: !visualAuditEnabled);
}

Future<void> loadAuditFonts() async {
  final loader = FontLoader('Nunito');
  for (final name in [
    'Nunito-Regular.ttf',
    'Nunito-Medium.ttf',
    'Nunito-SemiBold.ttf',
    'Nunito-Bold.ttf',
    'Nunito-Black.ttf',
  ]) {
    final bytes = await File('lib/src/assets/fonts/$name').readAsBytes();
    loader.addFont(SynchronousFuture<ByteData>(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

Future<void> shoot(
  WidgetTester tester,
  String name,
  Widget child, {
  Size size = const Size(900, 700),
  ACUIThemeData? theme,
  Future<void> Function(WidgetTester tester)? act,
}) async {
  await tester.binding.setSurfaceSize(size);
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  final key = GlobalKey();
  final effective = theme ?? ACUIThemeData.light();
  await tester.pumpWidget(
    RepaintBoundary(
      key: key,
      child: ACUIApp(
        theme: effective,
        darkTheme: ACUIThemeData.dark(),
        home: ColoredBox(color: effective.backgroundColor, child: child),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 800));
  if (act != null) {
    await act(tester);
    await tester.pump(const Duration(milliseconds: 300));
  }
  await expectLater(
    find.byKey(key),
    matchesGoldenFile('$visualAuditDir/$name.png'),
  );
}

Widget section(String label, Widget child) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Nunito',
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF8A7B66),
          ),
        ),
        const SizedBox(height: 8),
        child,
      ],
    ),
  );
}

Widget btn(
  String label, {
  ACUIButtonVariant v = ACUIButtonVariant.primary,
  bool danger = false,
  Color? color,
  Color? textColor,
}) {
  return ACUIButton(
    variant: v,
    danger: danger,
    color: color,
    textColor: textColor,
    onPressed: () {},
    child: Text(label),
  );
}
