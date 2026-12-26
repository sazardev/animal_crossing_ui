import 'dart:convert';
import 'dart:io';

import 'package:animal_crossing_ui/agent_setup.dart';
import 'package:flutter_test/flutter_test.dart';

Directory _tempDir() =>
    Directory.systemTemp.createTempSync('acui_agent_setup_test_');

String _read(Directory dir, List<String> segments) => File(
  [dir.path, ...segments].join(Platform.pathSeparator),
).readAsStringSync();

bool _exists(Directory dir, List<String> segments) =>
    File([dir.path, ...segments].join(Platform.pathSeparator)).existsSync();

void main() {
  final dirs = <Directory>[];

  Directory fixture() {
    final dir = _tempDir();
    dirs.add(dir);
    return dir;
  }

  tearDown(() {
    for (final dir in dirs) {
      if (dir.existsSync()) dir.deleteSync(recursive: true);
    }
    dirs.clear();
  });

  test(
    'auto installs OpenCode files and AGENTS.md when no agent folders exist',
    () {
      final dir = fixture();
      final result = ACUIAgentSetup.install(directory: dir);

      expect(result.targets, [ACUIAgentTarget.opencode]);
      expect(
        _exists(dir, ['.opencode', 'skills', 'animal-crossing-ui', 'SKILL.md']),
        isTrue,
      );
      expect(_exists(dir, ['.opencode', 'agents', 'acui-designer.md']), isTrue);
      expect(_exists(dir, ['.opencode', 'commands', 'acui-screen.md']), isTrue);
      expect(_exists(dir, ['AGENTS.md']), isTrue);
      expect(
        _read(dir, ['.opencode', 'skills', 'animal-crossing-ui', 'SKILL.md']),
        contains('name: animal-crossing-ui'),
      );
      expect(_read(dir, ['AGENTS.md']), contains('<!-- acui-agent:start -->'));
      expect(_read(dir, ['AGENTS.md']), contains('ACUITheme.of(context)'));
    },
  );

  test('auto detects existing Claude and Cursor folders', () {
    final dir = fixture();
    Directory([dir.path, '.claude'].join(Platform.pathSeparator)).createSync();
    Directory([dir.path, '.cursor'].join(Platform.pathSeparator)).createSync();

    final result = ACUIAgentSetup.install(directory: dir);

    expect(result.targets, [ACUIAgentTarget.claude, ACUIAgentTarget.cursor]);
    expect(
      _exists(dir, ['.claude', 'skills', 'animal-crossing-ui', 'SKILL.md']),
      isTrue,
    );
    expect(_exists(dir, ['.claude', 'commands', 'acui-screen.md']), isTrue);
    expect(
      _exists(dir, ['.cursor', 'rules', 'animal-crossing-ui.mdc']),
      isTrue,
    );
    expect(
      _read(dir, ['.cursor', 'rules', 'animal-crossing-ui.mdc']),
      contains('alwaysApply: false'),
    );
    expect(_exists(dir, ['.opencode']), isFalse);
  });

  test('target all installs every agent ecosystem', () {
    final dir = fixture();
    final result = ACUIAgentSetup.install(
      directory: dir,
      target: ACUIAgentTarget.all,
    );

    expect(result.targets, [
      ACUIAgentTarget.opencode,
      ACUIAgentTarget.claude,
      ACUIAgentTarget.cursor,
    ]);
    expect(
      _exists(dir, ['.opencode', 'skills', 'animal-crossing-ui', 'SKILL.md']),
      isTrue,
    );
    expect(
      _exists(dir, ['.claude', 'skills', 'animal-crossing-ui', 'SKILL.md']),
      isTrue,
    );
    expect(
      _exists(dir, ['.cursor', 'rules', 'animal-crossing-ui.mdc']),
      isTrue,
    );
    expect(_exists(dir, ['AGENTS.md']), isTrue);
  });

  test('codex target writes only AGENTS.md', () {
    final dir = fixture();
    final result = ACUIAgentSetup.install(
      directory: dir,
      target: ACUIAgentTarget.codex,
    );

    expect(result.targets, [ACUIAgentTarget.codex]);
    expect(_exists(dir, ['AGENTS.md']), isTrue);
    expect(_exists(dir, ['.opencode']), isFalse);
  });

  test('is idempotent and preserves existing AGENTS.md content', () {
    final dir = fixture();
    File(
      [dir.path, 'AGENTS.md'].join(Platform.pathSeparator),
    ).writeAsStringSync('# My project\n\nExisting guidance.\n');

    final first = ACUIAgentSetup.install(directory: dir);
    expect(first.updated, contains('AGENTS.md'));
    final firstContent = _read(dir, ['AGENTS.md']);
    expect(firstContent, startsWith('# My project\n\nExisting guidance.\n'));
    expect('<!-- acui-agent:start -->'.allMatches(firstContent).length, 1);

    final second = ACUIAgentSetup.install(directory: dir);
    expect(second.created, isEmpty);
    expect(second.updated, isEmpty);
    expect(second.unchanged, contains('AGENTS.md'));
    expect(_read(dir, ['AGENTS.md']), firstContent);
  });

  test('replaces an existing ACUI AGENTS.md block in place', () {
    final dir = fixture();
    final file = File([dir.path, 'AGENTS.md'].join(Platform.pathSeparator));
    file.writeAsStringSync(
      '# Intro\n\n<!-- acui-agent:start -->\nold\n<!-- acui-agent:end -->\n\n# Tail\n',
    );

    ACUIAgentSetup.install(directory: dir);

    final content = file.readAsStringSync();
    expect(content, startsWith('# Intro\n\n'));
    expect(content, endsWith('\n\n# Tail\n'));
    expect(content, contains('ACUITheme.of(context)'));
    expect(content, isNot(contains('\nold\n')));
    expect('<!-- acui-agent:start -->'.allMatches(content).length, 1);
  });

  test('dry run reports changes without writing files', () {
    final dir = fixture();
    final result = ACUIAgentSetup.install(directory: dir, dryRun: true);

    expect(result.dryRun, isTrue);
    expect(result.created, isNotEmpty);
    expect(dir.listSync(), isEmpty);
  });

  test('no-agents-md skips AGENTS.md', () {
    final dir = fixture();
    ACUIAgentSetup.install(
      directory: dir,
      target: ACUIAgentTarget.opencode,
      updateAgentsMd: false,
    );
    expect(_exists(dir, ['AGENTS.md']), isFalse);
    expect(_exists(dir, ['.opencode', 'commands', 'acui-screen.md']), isTrue);
  });

  test('CLI run supports --help, --version, --dir and errors', () {
    final dir = fixture();
    final out = StringBuffer();
    final err = StringBuffer();

    expect(ACUIAgentSetup.run(['--help'], output: _BufferSink(out)), 0);
    expect(out.toString(), contains('dart run animal_crossing_ui:setup_agent'));

    final versionOut = StringBuffer();
    expect(
      ACUIAgentSetup.run(['--version'], output: _BufferSink(versionOut)),
      0,
    );
    expect(
      versionOut.toString().trim(),
      'acui setup_agent $acuiAgentSetupVersion',
    );

    final installOut = StringBuffer();
    expect(
      ACUIAgentSetup.run(
        ['--dir', dir.path, '--target', 'claude', '--dry-run'],
        output: _BufferSink(installOut),
        errorOutput: _BufferSink(err),
      ),
      0,
    );
    expect(installOut.toString(), contains('[dry-run]'));
    expect(err.toString(), isEmpty);
    expect(dir.listSync(), isEmpty);

    expect(
      ACUIAgentSetup.run(
        ['--bogus'],
        output: _BufferSink(StringBuffer()),
        errorOutput: _BufferSink(err),
      ),
      64,
    );
    expect(err.toString(), contains('unknown argument'));

    expect(
      ACUIAgentSetup.run(
        ['--dir', '${dir.path}${Platform.pathSeparator}missing'],
        output: _BufferSink(StringBuffer()),
        errorOutput: _BufferSink(err),
      ),
      66,
    );

    expect(
      ACUIAgentSetup.run(
        ['--target', 'codex', '--no-agents-md'],
        output: _BufferSink(StringBuffer()),
        errorOutput: _BufferSink(err),
      ),
      64,
    );
  });
}

class _BufferSink implements IOSink {
  _BufferSink(this.buffer);

  final StringBuffer buffer;

  @override
  Encoding encoding = utf8;

  @override
  void writeln([Object? object = '']) => buffer.writeln(object);

  @override
  void write([Object? object = '']) => buffer.write(object);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
