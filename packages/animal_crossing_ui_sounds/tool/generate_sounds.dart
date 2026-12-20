// Generates the original, procedurally synthesized "island" sound pack.
//
// Run from the package root:
//   dart run tool/generate_sounds.dart
//
// Every sound is built from sine/marimba-style plucks, soft noise whooshes
// and gentle pentatonic intervals. No samples from third-party libraries or
// games are used.

import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

const int _sampleRate = 44100;

void main() {
  final outDir = Directory('assets/sounds')..createSync(recursive: true);
  final sounds = <String, List<double>>{
    'hover.wav': _hover(),
    'tap.wav': _tap(),
    'select.wav': _select(),
    'toggle.wav': _toggle(),
    'open.wav': _whoosh(seconds: 0.21, rising: true, seed: 31, peak: 0.3),
    'close.wav': _whoosh(seconds: 0.18, rising: false, seed: 47, peak: 0.26),
    'success.wav': _success(),
    'warning.wav': _warning(),
    'error.wav': _error(),
    'reward.wav': _reward(),
    'bell.wav': _bell(),
  };

  var totalBytes = 0;
  for (final entry in sounds.entries) {
    final wav = _encodeWav(entry.value);
    File('${outDir.path}/${entry.key}').writeAsBytesSync(wav);
    totalBytes += wav.length;
    final ms = (entry.value.length / _sampleRate * 1000).round();
    stdout.writeln(
      '${entry.key.padRight(12)} ${ms.toString().padLeft(4)} ms  '
      '${wav.length.toString().padLeft(6)} bytes',
    );
  }
  stdout.writeln('Total: $totalBytes bytes');
}

List<double> _buffer(double seconds) =>
    List<double>.filled((seconds * _sampleRate).round(), 0);

/// Adds a soft marimba/kalimba pluck: fast attack, exponential decay, a tiny
/// downward pitch bloom and partials that fade faster than the fundamental.
void _addPluck(
  List<double> out,
  double start,
  double frequency, {
  required double amplitude,
  double decay = 0.085,
  List<double> partials = const [1.0, 0.26, 0.08],
  List<double> ratios = const [1.0, 2.0, 4.0],
  double attack = 0.003,
  double pitchDrop = 0.012,
  double detune = 0.0,
}) {
  final from = (start * _sampleRate).round();
  if (from >= out.length) return;
  final length = math.min(
    out.length - from,
    (decay * 6.5 * _sampleRate).round(),
  );
  final attackSamples = math.max(1, (attack * _sampleRate).round());
  final base = frequency * (1 + detune);
  var phase = 0.0;
  for (var i = 0; i < length; i++) {
    final t = i / _sampleRate;
    final attackEnv = i < attackSamples ? i / attackSamples : 1.0;
    final env = attackEnv * math.exp(-t / decay);
    final instantaneous = base * (1 + pitchDrop * math.exp(-t / 0.012));
    phase += 2 * math.pi * instantaneous / _sampleRate;
    var sample = 0.0;
    for (var p = 0; p < partials.length; p++) {
      final partialEnv = math.exp(-t * (ratios[p] - 1) * 4.0);
      sample += partials[p] * partialEnv * math.sin(phase * ratios[p]);
    }
    out[from + i] += sample * env * amplitude;
  }
}

/// Adds a tiny low-passed noise transient for a wooden pick attack.
void _addNoiseTick(
  List<double> out,
  double start, {
  required double amplitude,
  double decay = 0.006,
  double smoothing = 0.4,
  int seed = 11,
}) {
  final from = (start * _sampleRate).round();
  if (from >= out.length) return;
  final length = math.min(
    out.length - from,
    (decay * 6 * _sampleRate).round(),
  );
  final random = math.Random(seed);
  var lp = 0.0;
  for (var i = 0; i < length; i++) {
    final t = i / _sampleRate;
    final white = random.nextDouble() * 2 - 1;
    lp += smoothing * (white - lp);
    final attack = math.min(1.0, i / 12);
    out[from + i] += lp * math.exp(-t / decay) * attack * amplitude;
  }
}

void _addToneSweep(
  List<double> out, {
  required double fromHz,
  required double toHz,
  required double amplitude,
}) {
  var phase = 0.0;
  for (var i = 0; i < out.length; i++) {
    final t = i / (out.length - 1);
    final frequency = fromHz + (toHz - fromHz) * t;
    phase += 2 * math.pi * frequency / _sampleRate;
    final env = math.sin(math.pi * t);
    out[i] += math.sin(phase) * env * env * amplitude;
  }
}

/// Soft paper/leaf whoosh: filtered noise with a moving cutoff plus a mellow
/// sine sweep for body.
List<double> _whoosh({
  required double seconds,
  required bool rising,
  required int seed,
  required double peak,
}) {
  final out = _buffer(seconds);
  final random = math.Random(seed);
  var lp = 0.0;
  for (var i = 0; i < out.length; i++) {
    final t = i / (out.length - 1);
    final env = math.sin(math.pi * t);
    final cutoff = rising
        ? 0.015 + 0.22 * t * t
        : 0.235 * (1 - t) * (1 - t) + 0.015;
    final white = random.nextDouble() * 2 - 1;
    lp += cutoff * (white - lp);
    out[i] = lp * env * 4.5;
  }
  _addToneSweep(
    out,
    fromHz: rising ? 420 : 620,
    toHz: rising ? 640 : 380,
    amplitude: 0.18,
  );
  return _finish(out, peak: peak);
}

List<double> _hover() {
  final out = _buffer(0.085);
  _addPluck(
    out,
    0,
    1046.5,
    amplitude: 0.5,
    decay: 0.026,
    partials: const [1.0, 0.12],
    ratios: const [1.0, 2.0],
    attack: 0.002,
    pitchDrop: 0.004,
  );
  return _finish(out, peak: 0.16, fadeSeconds: 0.006);
}

List<double> _tap() {
  final out = _buffer(0.16);
  _addPluck(
    out,
    0,
    523.25,
    amplitude: 0.9,
    decay: 0.048,
    partials: const [1.0, 0.3, 0.1],
    ratios: const [1.0, 2.0, 3.98],
    attack: 0.0025,
    pitchDrop: 0.02,
  );
  _addNoiseTick(out, 0, amplitude: 0.2, decay: 0.005, smoothing: 0.35);
  return _finish(out, peak: 0.52);
}

List<double> _select() {
  final out = _buffer(0.22);
  _addPluck(
    out,
    0,
    659.25,
    amplitude: 0.85,
    decay: 0.06,
    partials: const [1.0, 0.24, 0.07],
    ratios: const [1.0, 2.0, 4.0],
    pitchDrop: 0.016,
  );
  _addNoiseTick(
    out,
    0,
    amplitude: 0.1,
    decay: 0.004,
    smoothing: 0.3,
    seed: 17,
  );
  return _finish(out, peak: 0.46);
}

List<double> _toggle() {
  final out = _buffer(0.17);
  _addPluck(
    out,
    0,
    392,
    amplitude: 0.9,
    decay: 0.044,
    partials: const [1.0, 0.35, 0.12],
    ratios: const [1.0, 2.0, 3.0],
    pitchDrop: 0.03,
  );
  _addPluck(
    out,
    0.045,
    523.25,
    amplitude: 0.45,
    decay: 0.034,
    partials: const [1.0, 0.2],
    ratios: const [1.0, 2.0],
    pitchDrop: 0.01,
  );
  _addNoiseTick(
    out,
    0,
    amplitude: 0.16,
    decay: 0.005,
    smoothing: 0.3,
    seed: 23,
  );
  return _finish(out, peak: 0.48);
}

List<double> _success() {
  final out = _buffer(0.58);
  const notes = [523.25, 659.25, 783.99];
  for (var i = 0; i < notes.length; i++) {
    _addPluck(
      out,
      i * 0.075,
      notes[i],
      amplitude: 0.72 - i * 0.05,
      decay: 0.095,
      pitchDrop: 0.008,
      detune: i.isEven ? -0.004 : 0.004,
    );
  }
  _addPluck(
    out,
    0.225,
    1046.5,
    amplitude: 0.26,
    decay: 0.13,
    partials: const [1.0, 0.15],
    ratios: const [1.0, 2.0],
  );
  return _finish(out, peak: 0.58);
}

List<double> _reward() {
  final out = _buffer(0.85);
  const notes = [523.25, 659.25, 783.99, 1046.5];
  for (var i = 0; i < notes.length; i++) {
    _addPluck(
      out,
      i * 0.068,
      notes[i],
      amplitude: 0.68 - i * 0.03,
      decay: 0.11,
      pitchDrop: 0.006,
      detune: i.isEven ? -0.005 : 0.005,
    );
  }
  _addPluck(
    out,
    0.27,
    1567.98,
    amplitude: 0.15,
    decay: 0.17,
    partials: const [1.0, 0.4, 0.12],
    ratios: const [1.0, 2.0, 2.76],
    pitchDrop: 0,
  );
  _addPluck(
    out,
    0.34,
    2093,
    amplitude: 0.1,
    decay: 0.19,
    partials: const [1.0, 0.3],
    ratios: const [1.0, 2.0],
    pitchDrop: 0,
  );
  return _finish(out, peak: 0.64);
}

List<double> _warning() {
  final out = _buffer(0.46);
  _addPluck(
    out,
    0,
    659.25,
    amplitude: 0.7,
    decay: 0.09,
    partials: const [1.0, 0.16],
    ratios: const [1.0, 2.0],
    pitchDrop: 0.008,
  );
  _addPluck(
    out,
    0.13,
    523.25,
    amplitude: 0.62,
    decay: 0.12,
    partials: const [1.0, 0.14],
    ratios: const [1.0, 2.0],
    pitchDrop: 0.008,
  );
  return _finish(out, peak: 0.48);
}

List<double> _error() {
  final out = _buffer(0.5);
  _addPluck(
    out,
    0,
    440,
    amplitude: 0.75,
    decay: 0.11,
    partials: const [1.0, 0.12, 0.03],
    ratios: const [1.0, 2.0, 3.0],
    pitchDrop: 0.004,
  );
  _addPluck(
    out,
    0.14,
    349.23,
    amplitude: 0.68,
    decay: 0.14,
    partials: const [1.0, 0.1, 0.02],
    ratios: const [1.0, 2.0, 3.0],
    pitchDrop: 0.004,
  );
  return _finish(out, peak: 0.5);
}

List<double> _bell() {
  final out = _buffer(0.55);
  _addPluck(
    out,
    0,
    1318.51,
    amplitude: 0.55,
    decay: 0.13,
    partials: const [1.0, 0.42, 0.16, 0.07],
    ratios: const [1.0, 2.0, 2.76, 5.4],
    attack: 0.002,
    pitchDrop: 0,
  );
  _addPluck(
    out,
    0.075,
    1318.51,
    amplitude: 0.3,
    decay: 0.16,
    partials: const [1.0, 0.35, 0.12],
    ratios: const [1.0, 2.0, 2.76],
    attack: 0.002,
    pitchDrop: 0,
  );
  return _finish(out, peak: 0.48);
}

List<double> _finish(
  List<double> samples, {
  required double peak,
  double fadeSeconds = 0.004,
}) {
  final fadeSamples = math.max(1, (fadeSeconds * _sampleRate).round());
  for (var i = 0; i < fadeSamples && i < samples.length; i++) {
    final gain = i / fadeSamples;
    samples[i] *= gain;
    samples[samples.length - 1 - i] *= gain;
  }
  var maxAbs = 0.0;
  for (final sample in samples) {
    final magnitude = sample.abs();
    if (magnitude > maxAbs) maxAbs = magnitude;
  }
  if (maxAbs == 0) return samples;
  final gain = peak / maxAbs;
  for (var i = 0; i < samples.length; i++) {
    samples[i] = (samples[i] * gain).clamp(-1.0, 1.0);
  }
  return samples;
}

Uint8List _encodeWav(List<double> samples) {
  final dataBytes = samples.length * 2;
  final bytes = ByteData(44 + dataBytes);
  void writeAscii(int offset, String text) {
    for (var i = 0; i < text.length; i++) {
      bytes.setUint8(offset + i, text.codeUnitAt(i));
    }
  }

  writeAscii(0, 'RIFF');
  bytes.setUint32(4, 36 + dataBytes, Endian.little);
  writeAscii(8, 'WAVE');
  writeAscii(12, 'fmt ');
  bytes.setUint32(16, 16, Endian.little);
  bytes.setUint16(20, 1, Endian.little);
  bytes.setUint16(22, 1, Endian.little);
  bytes.setUint32(24, _sampleRate, Endian.little);
  bytes.setUint32(28, _sampleRate * 2, Endian.little);
  bytes.setUint16(32, 2, Endian.little);
  bytes.setUint16(34, 16, Endian.little);
  writeAscii(36, 'data');
  bytes.setUint32(40, dataBytes, Endian.little);
  for (var i = 0; i < samples.length; i++) {
    final value = (samples[i].clamp(-1.0, 1.0) * 32767).round();
    bytes.setInt16(44 + i * 2, value, Endian.little);
  }
  return bytes.buffer.asUint8List();
}
