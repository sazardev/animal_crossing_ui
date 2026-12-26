import 'dart:io';
import 'dart:typed_data';

import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:animal_crossing_ui_sounds/animal_crossing_ui_sounds.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ACUISoundPack.island', () {
    const pack = ACUISoundPack.island();

    test('maps every semantic ACUISound to a bundled file', () {
      for (final sound in ACUISound.values) {
        final file = pack.fileNameFor(sound);
        expect(file, isNotNull, reason: 'Missing sound mapping for $sound');
        expect(file, endsWith('.wav'));
        expect(
          File('assets/sounds/$file').existsSync(),
          isTrue,
          reason: 'Missing asset for $sound: $file',
        );
      }
    });

    test('bundled WAV files are short, valid and click-free', () {
      for (final entry in pack.files.entries) {
        final bytes = File('assets/sounds/${entry.value}').readAsBytesSync();
        final data = ByteData.sublistView(bytes);

        String tag(int offset) =>
            String.fromCharCodes(bytes.sublist(offset, offset + 4));
        expect(tag(0), 'RIFF', reason: entry.value);
        expect(tag(8), 'WAVE', reason: entry.value);
        expect(tag(12), 'fmt ', reason: entry.value);
        expect(data.getUint16(20, Endian.little), 1, reason: 'PCM');
        expect(data.getUint16(22, Endian.little), 1, reason: 'mono');
        expect(data.getUint32(24, Endian.little), 44100, reason: 'sample rate');
        expect(data.getUint16(34, Endian.little), 16, reason: '16-bit');
        expect(tag(36), 'data', reason: entry.value);

        final sampleCount = (bytes.length - 44) ~/ 2;
        final seconds = sampleCount / 44100;
        expect(
          seconds,
          inInclusiveRange(0.05, 1.0),
          reason: '${entry.value} is $seconds s',
        );

        var peak = 0;
        for (var i = 0; i < sampleCount; i++) {
          final sample = data.getInt16(44 + i * 2, Endian.little).abs();
          if (sample > peak) peak = sample;
        }
        expect(peak, inInclusiveRange(1500, 32767), reason: entry.value);
        expect(
          data.getInt16(44, Endian.little).abs(),
          lessThan(400),
          reason: '${entry.value} starts with a click',
        );
        expect(
          data.getInt16(44 + (sampleCount - 1) * 2, Endian.little).abs(),
          lessThan(400),
          reason: '${entry.value} ends with a click',
        );
      }
    });

    test('exposes the package asset prefix for AudioCache', () {
      expect(
        pack.assetPrefix,
        'packages/animal_crossing_ui_sounds/assets/sounds/',
      );
    });
  });

  test('custom packs can map a subset of sounds and a custom prefix', () {
    const pack = ACUISoundPack(
      files: {ACUISound.tap: 'tap.ogg'},
      assetPrefix: 'assets/sfx/',
    );
    expect(pack.fileNameFor(ACUISound.tap), 'tap.ogg');
    expect(pack.fileNameFor(ACUISound.bell), isNull);
    expect(pack.assetPrefix, 'assets/sfx/');
  });
}
