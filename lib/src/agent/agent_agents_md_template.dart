/// AGENTS.md section installed by `setup_agent`.
library;

/// Marker appended to consumer `AGENTS.md` files. Kept idempotent by wrapping
/// the block in start/end HTML comments.
const String acuiAgentsMdStart = '<!-- acui-agent:start -->';
const String acuiAgentsMdEnd = '<!-- acui-agent:end -->';

/// Guidance that consumer projects get in their `AGENTS.md`.
const String acuiAgentsMdSection = '''$acuiAgentsMdStart
## Animal Crossing UI (ACUI)

This project uses `animal_crossing_ui` — a cozy, flat, **Material-free and
Cupertino-free** Flutter design system.

- Read the ACUI skill before changing UI: `.opencode/skills/animal-crossing-ui/SKILL.md`
  or `.claude/skills/animal-crossing-ui/SKILL.md`.
- Use `ACUITheme.of(context)`, `ACUIReferenceColors`, `ACUISpacing`,
  `ACUIBorderRadius`, `ACUITextStyles`, `ACUIAnimations` and `ACUIShadows`
  instead of hardcoded colors, spacing, radii or durations.
- Build screens with `ACUIApp`, `ACUIScaffold`, `ACUICard`, `ACUIButton`,
  `ACUITextField`, `ACUITag`, `ACUIListTile`, `ACUIDataTable`, overlays and the
  game widgets. Do not import `material.dart` or `cupertino.dart` for ACUI UI.
- Presets: `ACUIThemePresets.island()`, `autumn()`, `winter()`, etc. (all accept
  `dark: true`); custom brand themes via `ACUIThemePresets.custom(...)`.
- Include disabled/loading/error/empty states, focus/semantics, 44 px targets and
  layouts that work at 390×844 and 1440×900.
- Docs: https://animal-crossing-ui.sazardev.stream/llms.txt ·
  https://github.com/sazardev/animal_crossing_ui/tree/master/doc/components
- One-command agent setup: `dart run animal_crossing_ui:setup_agent --target all`
$acuiAgentsMdEnd''';
