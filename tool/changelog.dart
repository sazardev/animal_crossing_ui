import 'dart:io';

const _repositoryUrl = 'https://github.com/sazardev/animal_crossing_ui';

const _usage = '''
Usage:
  dart tool/changelog.dart notes [--version X.Y.Z] [--from REF] [--to REF]
  dart tool/changelog.dart release <version> [--date YYYY-MM-DD] [--write] [--from REF] [--to REF]

Generates Keep a Changelog style notes from Conventional Commits since the previous v* tag:
  feat                  -> Added
  fix                   -> Fixed
  perf, refactor, revert -> Changed
  security              -> Security
  type! / BREAKING CHANGE -> Breaking Changes

Examples:
  dart tool/changelog.dart release 0.8.3 --write
  dart tool/changelog.dart notes --version 0.8.3
''';

const _categoryOrder = [
  'Breaking Changes',
  'Added',
  'Changed',
  'Fixed',
  'Security',
];

const _typeCategories = <String, String>{
  'feat': 'Added',
  'fix': 'Fixed',
  'perf': 'Changed',
  'refactor': 'Changed',
  'revert': 'Changed',
  'security': 'Security',
};

const _ignoredTypes = {
  'build',
  'chore',
  'ci',
  'docs',
  'style',
  'test',
};

final _conventionalPattern = RegExp(
  r'^([A-Za-z]+)(?:\(([^)]+)\))?(!)?:\s*(.+)$',
);
final _releasePattern = RegExp(
  r'^chore(?:\([^)]*\))?!?:\s*release\s+v?\d',
  caseSensitive: false,
);
final _breakingFooterPattern = RegExp(
  r'^BREAKING[ -]CHANGE:\s*(.+)$',
  caseSensitive: false,
  multiLine: true,
);
final _semverPattern = RegExp(r'^v?(\d+)\.(\d+)\.(\d+)(?:[-+].*)?$');

class _CliException implements Exception {
  const _CliException(this.message);

  final String message;

  @override
  String toString() => message;
}

class _Commit {
  const _Commit({
    required this.subject,
    required this.body,
  });

  final String subject;
  final String body;
}

void main(List<String> arguments) {
  try {
    exitCode = _run(arguments);
  } on _CliException catch (error) {
    stderr.writeln('error: ${error.message}\n');
    stderr.writeln(_usage);
    exitCode = 64;
  } on ProcessException catch (error) {
    stderr.writeln('error: ${error.message}');
    exitCode = 1;
  }
}

int _run(List<String> arguments) {
  if (arguments.isEmpty) {
    stderr.writeln(_usage);
    return 64;
  }
  if (arguments.contains('--help') || arguments.contains('-h')) {
    stdout.writeln(_usage);
    return 0;
  }

  final command = arguments.first;
  final rest = arguments.sublist(1);
  final options = <String, String>{};
  final positionals = <String>[];
  var write = false;

  for (var index = 0; index < rest.length; index++) {
    final argument = rest[index];
    if (argument == '--write') {
      write = true;
      continue;
    }
    if (argument == '--from' ||
        argument == '--to' ||
        argument == '--version' ||
        argument == '--date') {
      if (index + 1 >= rest.length) {
        throw _CliException('Missing value for $argument.');
      }
      options[argument.substring(2)] = rest[++index];
      continue;
    }
    if (argument.startsWith('--')) {
      throw _CliException('Unknown option: $argument.');
    }
    positionals.add(argument);
  }

  switch (command) {
    case 'notes':
      final version = _normalizeVersion(
        options['version'] ?? _detectVersion(),
      );
      final to = options['to'] ?? 'HEAD';
      final from = options['from'] ?? _previousTag(version, to);
      final groups = _collectGroups(from: from, to: to);
      final body = _renderSections(groups);
      if (body.isEmpty) {
        stderr.writeln(
          'No user-facing commits found for $version'
          '${from == null ? '' : ' since $from'}.',
        );
        return 1;
      }
      final compare = from == null
          ? ''
          : '\n\n**Full Changelog**: '
                '$_repositoryUrl/compare/$from...v$version';
      stdout.writeln('$body$compare');
      return 0;

    case 'release':
      final version = _normalizeVersion(
        positionals.isNotEmpty
            ? positionals.first
            : options['version'] ?? _detectVersion(),
      );
      _validateVersion(version);
      final date = options['date'] ?? _today();
      if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(date)) {
        throw _CliException(
          'Invalid --date value "$date" (expected YYYY-MM-DD).',
        );
      }
      final to = options['to'] ?? 'HEAD';
      final from = options['from'] ?? _previousTag(version, to);
      final groups = _collectGroups(from: from, to: to);
      final body = _renderSections(groups);
      if (body.isEmpty) {
        stderr.writeln(
          'No user-facing commits found for $version'
          '${from == null ? '' : ' since $from'}.',
        );
        return 1;
      }
      final section = '## [$version] - $date\n\n$body';
      if (!write) {
        stdout.writeln(section);
        return 0;
      }
      final changelog = File('${_repoRoot()}/CHANGELOG.md');
      if (!changelog.existsSync()) {
        throw const _CliException('CHANGELOG.md not found at repository root.');
      }
      changelog.writeAsStringSync(
        _upsertSection(changelog.readAsStringSync(), version, section),
      );
      stdout.writeln('Updated CHANGELOG.md with [$version] release notes.');
      return 0;

    default:
      throw _CliException('Unknown command: $command.');
  }
}

List<_Commit> _commits({String? from, String? to}) {
  final target = to ?? 'HEAD';
  final range = from == null ? target : '$from..$target';
  const format = '--format=%s%x1f%b%x1e';
  final raw = _git(['log', '--no-merges', '--reverse', format, range]);
  final commits = <_Commit>[];
  for (final record in raw.split('\x1e')) {
    final trimmed = record.trim();
    if (trimmed.isEmpty) {
      continue;
    }
    final parts = trimmed.split('\x1f');
    final subject = parts.first.trim();
    final body = parts.length > 1 ? parts.sublist(1).join('\x1f').trim() : '';
    if (subject.isEmpty) {
      continue;
    }
    commits.add(_Commit(subject: subject, body: body));
  }
  return commits;
}

Map<String, List<String>> _collectGroups({
  required String? from,
  required String to,
}) {
  final groups = <String, List<String>>{
    for (final category in _categoryOrder) category: <String>[],
  };

  for (final commit in _commits(from: from, to: to)) {
    final subject = commit.subject;
    if (_releasePattern.hasMatch(subject)) {
      continue;
    }
    final match = _conventionalPattern.firstMatch(subject);
    String? type;
    String? scope;
    var breaking = false;
    var summary = subject;

    if (match != null) {
      type = match.group(1)!.toLowerCase();
      scope = match.group(2);
      breaking = match.group(3) == '!';
      summary = match.group(4)!.trim();
    }

    final breakingFooter = _breakingFooterPattern.firstMatch(commit.body);
    String? breakingDetail;
    if (breakingFooter != null) {
      breaking = true;
      final detail = breakingFooter.group(1)!.trim();
      if (detail.isNotEmpty) {
        breakingDetail = detail;
      }
    }

    String? category;
    if (type != null) {
      category = _typeCategories[type];
      if (category == null && _ignoredTypes.contains(type) && !breaking) {
        continue;
      }
    } else {
      category = 'Changed';
    }

    if (breaking) {
      final detail = breakingDetail == null
          ? summary
          : '$summary ($breakingDetail)';
      groups['Breaking Changes']!.add(_bullet(detail, scope));
      continue;
    }
    if (category == null) {
      continue;
    }
    groups[category]!.add(_bullet(summary, scope));
  }
  return groups;
}

String _bullet(String summary, String? scope) {
  final trimmed = summary.trim();
  final text = trimmed.isEmpty
      ? trimmed
      : '${trimmed[0].toUpperCase()}${trimmed.substring(1)}';
  final prefix = scope == null || scope.isEmpty ? '' : '**$scope:** ';
  return '- $prefix$text';
}

String _renderSections(Map<String, List<String>> groups) {
  final buffer = StringBuffer();
  for (final category in _categoryOrder) {
    final bullets = groups[category];
    if (bullets == null || bullets.isEmpty) {
      continue;
    }
    if (buffer.isNotEmpty) {
      buffer.writeln();
    }
    buffer
      ..writeln('### $category')
      ..writeln(bullets.join('\n'));
  }
  return buffer.toString().trimRight();
}

String _upsertSection(String content, String version, String section) {
  final versionHeading = RegExp(
    '^## \\[${RegExp.escape(version)}\\].*\$',
    multiLine: true,
  );
  final headings = RegExp(
    r'^## \[',
    multiLine: true,
  ).allMatches(content).toList();
  final existing = versionHeading.firstMatch(content);

  if (existing != null) {
    final start = existing.start;
    final next = headings.where((match) => match.start > start).firstOrNull;
    final before = content.substring(0, start).trimRight();
    final after = next == null ? '' : content.substring(next.start).trimLeft();
    return after.isEmpty
        ? '$before\n\n$section\n'
        : '$before\n\n$section\n\n$after';
  }

  final firstHeading = headings.isEmpty ? null : headings.first;
  if (firstHeading == null) {
    return '${content.trimRight()}\n\n$section\n';
  }
  final before = content.substring(0, firstHeading.start).trimRight();
  final after = content.substring(firstHeading.start);
  return '$before\n\n$section\n\n$after';
}

String? _previousTag(String version, String to) {
  final target = _parseSemver(version);
  final raw = _git(['tag', '--merged', to, '--list', 'v*']);
  final candidates =
      raw
          .split('\n')
          .map((line) => line.trim())
          .where((tag) => tag.isNotEmpty)
          .map((tag) => (tag: tag, semver: _parseSemver(tag.substring(1))))
          .where((entry) => entry.semver != null)
          .where(
            (entry) =>
                target == null || _compareSemver(entry.semver!, target) < 0,
          )
          .toList()
        ..sort((a, b) => _compareSemver(b.semver!, a.semver!));
  if (candidates.isEmpty) {
    return null;
  }
  return candidates.first.tag;
}

({int major, int minor, int patch})? _parseSemver(String value) {
  final match = _semverPattern.firstMatch(value.trim());
  if (match == null) {
    return null;
  }
  return (
    major: int.parse(match.group(1)!),
    minor: int.parse(match.group(2)!),
    patch: int.parse(match.group(3)!),
  );
}

int _compareSemver(
  ({int major, int minor, int patch}) a,
  ({int major, int minor, int patch}) b,
) {
  if (a.major != b.major) {
    return a.major.compareTo(b.major);
  }
  if (a.minor != b.minor) {
    return a.minor.compareTo(b.minor);
  }
  return a.patch.compareTo(b.patch);
}

String _normalizeVersion(String value) {
  final trimmed = value.trim();
  return trimmed.startsWith('v') ? trimmed.substring(1) : trimmed;
}

void _validateVersion(String version) {
  if (!_semverPattern.hasMatch(version)) {
    throw _CliException('Invalid version "$version" (expected X.Y.Z).');
  }
}

String _detectVersion() {
  final envVersion = Platform.environment['GITHUB_REF_NAME'];
  if (envVersion != null && envVersion.trim().isNotEmpty) {
    return _normalizeVersion(envVersion);
  }
  final pubspec = File('${_repoRoot()}/pubspec.yaml');
  if (pubspec.existsSync()) {
    final match = RegExp(
      r'^version:\s*(\S+)',
      multiLine: true,
    ).firstMatch(pubspec.readAsStringSync());
    if (match != null) {
      return match.group(1)!;
    }
  }
  throw const _CliException(
    'Could not detect a version. Pass --version X.Y.Z.',
  );
}

String _today() {
  final now = DateTime.now().toUtc();
  String twoDigits(int value) => value.toString().padLeft(2, '0');
  return '${now.year}-${twoDigits(now.month)}-${twoDigits(now.day)}';
}

String _git(List<String> arguments) {
  final result = Process.runSync(
    'git',
    arguments,
    workingDirectory: _repoRoot(),
  );
  final stdoutText = result.stdout as String;
  final stderrText = result.stderr as String;
  if (result.exitCode != 0) {
    throw ProcessException(
      'git',
      arguments,
      stderrText.trim().isEmpty ? stdoutText.trim() : stderrText.trim(),
      result.exitCode,
    );
  }
  return stdoutText;
}

String? _cachedRoot;

String _repoRoot() {
  final cached = _cachedRoot;
  if (cached != null) {
    return cached;
  }
  final result = Process.runSync('git', ['rev-parse', '--show-toplevel']);
  final stdoutText = (result.stdout as String).trim();
  if (result.exitCode != 0 || stdoutText.isEmpty) {
    throw ProcessException(
      'git',
      ['rev-parse', '--show-toplevel'],
      (result.stderr as String).trim(),
      result.exitCode,
    );
  }
  _cachedRoot = stdoutText;
  return stdoutText;
}
