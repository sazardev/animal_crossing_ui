/// One-command setup that installs Animal Crossing UI (ACUI) guidance for AI
/// coding agents into a Flutter project.
///
/// Run from a Flutter project that depends on `animal_crossing_ui`:
///
/// ```sh
/// dart run animal_crossing_ui:setup_agent
/// dart run animal_crossing_ui:setup_agent --target all
/// ```
library;

import 'dart:io';

import 'src/agent/agent_agents_md_template.dart';
import 'src/agent/agent_role_templates.dart';
import 'src/agent/agent_skill_template.dart';

/// Version reported by `--version`.
const String acuiAgentSetupVersion = '0.8.0';

/// Supported agent ecosystems for [ACUIAgentSetup.install].
enum ACUIAgentTarget {
  /// Detect existing `.opencode`, `.claude` or `.cursor` directories; install
  /// OpenCode files if none exist. Always updates `AGENTS.md` unless disabled.
  auto,

  /// `.opencode/skills`, `.opencode/agents` and `.opencode/commands`.
  opencode,

  /// `.claude/skills` and `.claude/commands`.
  claude,

  /// `.cursor/rules/animal-crossing-ui.mdc`.
  cursor,

  /// `AGENTS.md` only (for Codex and other AGENTS.md-aware agents).
  codex,

  /// OpenCode + Claude + Cursor + `AGENTS.md`.
  all,
}

/// Summary of one [ACUIAgentSetup.install] run.
class ACUIAgentInstallResult {
  const ACUIAgentInstallResult({
    required this.targets,
    required this.created,
    required this.updated,
    required this.unchanged,
    required this.dryRun,
  });

  /// Effective targets that were selected.
  final List<ACUIAgentTarget> targets;

  /// Files created relative to the target directory.
  final List<String> created;

  /// Existing files whose content changed.
  final List<String> updated;

  /// Files that already matched the desired content.
  final List<String> unchanged;

  /// Whether the run was a dry run.
  final bool dryRun;
}

/// Installs ACUI agent files into a project directory.
class ACUIAgentSetup {
  const ACUIAgentSetup._();

  /// Version reported by `--version`.
  static const String version = acuiAgentSetupVersion;

  /// Runs the CLI entrypoint. Returns a process exit code.
  static int run(
    List<String> args, {
    IOSink? output,
    IOSink? errorOutput,
    Directory? workingDirectory,
  }) {
    final out = output ?? stdout;
    final err = errorOutput ?? stderr;

    if (args.contains('--help') || args.contains('-h')) {
      out.writeln(_usage);
      return 0;
    }
    if (args.contains('--version')) {
      out.writeln('acui setup_agent $version');
      return 0;
    }

    final parsed = _parseArgs(args, err);
    if (parsed == null) return 64;

    final baseDir = workingDirectory ?? Directory.current;
    final targetDir = parsed.directory == null
        ? baseDir
        : Directory(
            parsed.directory!.startsWith('/') ||
                    (Platform.isWindows && parsed.directory!.contains(':'))
                ? parsed.directory!
                : '${baseDir.path}${Platform.pathSeparator}${parsed.directory}',
          );
    if (!targetDir.existsSync()) {
      err.writeln('Error: directory does not exist: ${targetDir.path}');
      return 66;
    }
    if (parsed.target == ACUIAgentTarget.codex && parsed.noAgentsMd) {
      err.writeln(
        'Error: --target codex only writes AGENTS.md; remove '
        '--no-agents-md or pick another target.',
      );
      return 64;
    }

    final result = install(
      directory: targetDir,
      target: parsed.target,
      updateAgentsMd: !parsed.noAgentsMd,
      dryRun: parsed.dryRun,
    );
    _printResult(result, out);
    return 0;
  }

  /// Writes the ACUI skill, agent, command and/or rule files for [target].
  ///
  /// Existing unrelated files are never deleted; only ACUI-owned files and the
  /// marked AGENTS.md block are created or updated. Repeated calls are
  /// idempotent.
  static ACUIAgentInstallResult install({
    required Directory directory,
    ACUIAgentTarget target = ACUIAgentTarget.auto,
    bool updateAgentsMd = true,
    bool dryRun = false,
  }) {
    final effectiveTargets = _resolveTargets(directory, target);
    final created = <String>[];
    final updated = <String>[];
    final unchanged = <String>[];

    void writeFile(List<String> segments, String content) {
      final relative = segments.join('/');
      final file = File(_join(directory, segments));
      if (file.existsSync()) {
        final current = file.readAsStringSync();
        if (current == content) {
          unchanged.add(relative);
          return;
        }
        updated.add(relative);
      } else {
        created.add(relative);
      }
      if (dryRun) return;
      file.parent.createSync(recursive: true);
      file.writeAsStringSync(content);
    }

    void writeAgentsMd() {
      final agentsFile = File(_join(directory, ['AGENTS.md']));
      final existing = agentsFile.existsSync()
          ? agentsFile.readAsStringSync()
          : '';
      final next = _mergeAgentsMd(existing);
      if (existing == next) {
        unchanged.add('AGENTS.md');
        return;
      }
      if (agentsFile.existsSync()) {
        updated.add('AGENTS.md');
      } else {
        created.add('AGENTS.md');
      }
      if (dryRun) return;
      agentsFile.writeAsStringSync(next);
    }

    final skillBody = _skillBody();
    for (final effective in effectiveTargets) {
      switch (effective) {
        case ACUIAgentTarget.opencode:
          writeFile(
            ['.opencode', 'skills', 'animal-crossing-ui', 'SKILL.md'],
            acuiAgentSkillMarkdown,
          );
          writeFile(
            ['.opencode', 'agents', 'acui-designer.md'],
            acuiDesignerAgentMarkdown,
          );
          writeFile(
            ['.opencode', 'commands', 'acui-screen.md'],
            acuiScreenCommandMarkdown,
          );
        case ACUIAgentTarget.claude:
          writeFile(
            ['.claude', 'skills', 'animal-crossing-ui', 'SKILL.md'],
            acuiAgentSkillMarkdown,
          );
          writeFile(
            ['.claude', 'commands', 'acui-screen.md'],
            acuiScreenCommandMarkdown,
          );
        case ACUIAgentTarget.cursor:
          writeFile(
            ['.cursor', 'rules', 'animal-crossing-ui.mdc'],
            buildAcuiCursorRule(skillBody),
          );
        case ACUIAgentTarget.codex:
        case ACUIAgentTarget.auto:
        case ACUIAgentTarget.all:
          break;
      }
    }

    if (updateAgentsMd || effectiveTargets.contains(ACUIAgentTarget.codex)) {
      writeAgentsMd();
    }

    return ACUIAgentInstallResult(
      targets: effectiveTargets,
      created: created,
      updated: updated,
      unchanged: unchanged,
      dryRun: dryRun,
    );
  }

  static List<ACUIAgentTarget> _resolveTargets(
    Directory directory,
    ACUIAgentTarget target,
  ) {
    switch (target) {
      case ACUIAgentTarget.auto:
        final detected = <ACUIAgentTarget>[];
        if (_entryExists(directory, ['.opencode'])) {
          detected.add(ACUIAgentTarget.opencode);
        }
        if (_entryExists(directory, ['.claude'])) {
          detected.add(ACUIAgentTarget.claude);
        }
        if (_entryExists(directory, ['.cursor'])) {
          detected.add(ACUIAgentTarget.cursor);
        }
        return detected.isEmpty ? const [ACUIAgentTarget.opencode] : detected;
      case ACUIAgentTarget.all:
        return const [
          ACUIAgentTarget.opencode,
          ACUIAgentTarget.claude,
          ACUIAgentTarget.cursor,
        ];
      case ACUIAgentTarget.opencode:
        return const [ACUIAgentTarget.opencode];
      case ACUIAgentTarget.claude:
        return const [ACUIAgentTarget.claude];
      case ACUIAgentTarget.cursor:
        return const [ACUIAgentTarget.cursor];
      case ACUIAgentTarget.codex:
        return const [ACUIAgentTarget.codex];
    }
  }

  static bool _entryExists(Directory directory, List<String> segments) {
    final path = _join(directory, segments);
    return FileSystemEntity.typeSync(path) != FileSystemEntityType.notFound;
  }

  static String _join(Directory directory, List<String> segments) {
    return [directory.path, ...segments].join(Platform.pathSeparator);
  }

  static String _skillBody() {
    final parts = acuiAgentSkillMarkdown.split('---');
    if (parts.length < 3) return acuiAgentSkillMarkdown;
    return parts.sublist(2).join('---').replaceFirst(RegExp(r'^\s+'), '');
  }

  static String _mergeAgentsMd(String existing) {
    const block = acuiAgentsMdSection;
    final start = existing.indexOf(acuiAgentsMdStart);
    final end = existing.indexOf(acuiAgentsMdEnd);
    if (start != -1 && end > start) {
      final afterEnd = end + acuiAgentsMdEnd.length;
      return existing.replaceRange(start, afterEnd, block);
    }
    if (existing.trim().isEmpty) return '$block\n';
    final separator = existing.endsWith('\n') ? '\n' : '\n\n';
    return '$existing$separator$block\n';
  }

  static void _printResult(ACUIAgentInstallResult result, IOSink out) {
    final prefix = result.dryRun ? '[dry-run] ' : '';
    out.writeln('${prefix}Animal Crossing UI agent setup');
    out.writeln('Targets: ${result.targets.map((t) => t.name).join(', ')}');
    for (final path in result.created) {
      out.writeln('  + created   $path');
    }
    for (final path in result.updated) {
      out.writeln('  ~ updated   $path');
    }
    for (final path in result.unchanged) {
      out.writeln('  = unchanged $path');
    }
    if (result.created.isEmpty &&
        result.updated.isEmpty &&
        result.unchanged.isEmpty) {
      out.writeln('  Nothing to write.');
    }
    if (result.dryRun) {
      out.writeln('No files were changed.');
    } else {
      out.writeln('');
      out.writeln('Done. Your agent can now read the ACUI skill and AGENTS.md');
      out.writeln(
        'guidance. Try: /acui-screen home page with daily tasks, or ask',
      );
      out.writeln('your assistant to build a screen using Animal Crossing UI.');
    }
  }

  static _ParsedArgs? _parseArgs(List<String> args, IOSink err) {
    var target = ACUIAgentTarget.auto;
    String? directory;
    var noAgentsMd = false;
    var dryRun = false;

    for (var i = 0; i < args.length; i++) {
      final arg = args[i];
      String? valueFor(String flag) {
        if (arg.startsWith('$flag=')) return arg.substring(flag.length + 1);
        if (i + 1 < args.length) return args[++i];
        err.writeln('Error: $flag requires a value.');
        return null;
      }

      if (arg == '--target' || arg.startsWith('--target=')) {
        final raw = valueFor('--target');
        if (raw == null) return null;
        final parsedTarget = ACUIAgentTarget.values
            .where((item) => item.name == raw)
            .firstOrNull;
        if (parsedTarget == null) {
          err.writeln(
            'Error: unknown target "$raw". Use one of: '
            '${ACUIAgentTarget.values.map((t) => t.name).join(', ')}.',
          );
          return null;
        }
        target = parsedTarget;
      } else if (arg == '--dir' || arg.startsWith('--dir=')) {
        directory = valueFor('--dir');
        if (directory == null) return null;
      } else if (arg == '--no-agents-md') {
        noAgentsMd = true;
      } else if (arg == '--dry-run') {
        dryRun = true;
      } else {
        err.writeln('Error: unknown argument "$arg".');
        err.writeln('Run with --help to see available options.');
        return null;
      }
    }
    return _ParsedArgs(
      target: target,
      directory: directory,
      noAgentsMd: noAgentsMd,
      dryRun: dryRun,
    );
  }

  static const String _usage = '''
Installs the Animal Crossing UI (ACUI) agent skill, designer subagent,
screen command and AGENTS.md guidance into your Flutter project.

Usage:
  dart run animal_crossing_ui:setup_agent [options]

Options:
  --target <name>    Agent files to install (default: auto):
                       auto      detect existing .opencode/.claude/.cursor;
                                 otherwise install OpenCode files
                       opencode  .opencode/skills, /agents and /commands
                       claude    .claude/skills and .claude/commands
                       cursor    .cursor/rules/animal-crossing-ui.mdc
                       codex     AGENTS.md only
                       all       OpenCode + Claude + Cursor + AGENTS.md
  --dir <path>       Project directory to write into (default: current)
  --no-agents-md     Do not create or update AGENTS.md
  --dry-run          Print what would change without writing files
  --help, -h         Show this help
  --version          Print the setup version
''';
}

class _ParsedArgs {
  const _ParsedArgs({
    required this.target,
    required this.directory,
    required this.noAgentsMd,
    required this.dryRun,
  });

  final ACUIAgentTarget target;
  final String? directory;
  final bool noAgentsMd;
  final bool dryRun;
}
