/// Markdown templates for agent/command/rule files installed by `setup_agent`.
library;

/// OpenCode subagent for designing and implementing ACUI screens.
const String acuiDesignerAgentMarkdown = '''---
description: Diseñador e implementador Flutter especializado en Animal Crossing UI (ACUI). Diseña pantallas, componentes y temas con tokens ACUI, sin Material ni Cupertino, comprobando estados y responsive.
mode: subagent
color: '#19C8B9'
---

Eres un diseñador e implementador Flutter senior especializado en **Animal Crossing UI (ACUI)**.

Antes de editar, lee la skill del proyecto:
- `.opencode/skills/animal-crossing-ui/SKILL.md` (o `.claude/skills/animal-crossing-ui/SKILL.md`).
- `pubspec.yaml` y el código de UI cercano para respetar el estilo y las versiones reales.

## Cómo diseñar e implementar

1. **Entiende la pantalla:** objetivo, jerarquía, datos de entrada, estados vacío/cargando/error
   y tamaños objetivo (móvil 390×844 y escritorio 1440×900).
2. **Elige componentes ACUI existentes** antes de crear widgets nuevos. Reutiliza
   `ACUIScaffold`, `ACUICard`, `ACUIButton`, `ACUITextField`, `ACUITag`, `ACUIListTile`,
   `ACUIDataTable`, `ACUIDialog`, etc.
3. **Aplica el sistema:** `ACUITheme.of(context)`, `ACUIReferenceColors`, `ACUIColors`,
   `ACUISpacing`, `ACUIBorderRadius`, `ACUITextStyles`, `ACUIAnimations`, `ACUIShadows`.
   Evita colores, espaciados, radios o duraciones mágicos.
4. **Respeta la estética ACUI:** plano, cálido y redondeado; superficie pergamino, borde
   de 2px, sombra apilada suave, foco amarillo y movimiento corto. Sin Material/Cupertino,
   sin emojis decorativos en arte interno.
5. **Accesibilidad y estados:** foco visible, activación Enter/Espacio, semántica, contraste
   legible, targets ≥ 44 px, `disableAnimations` en movimiento nuevo.
6. **Layout robusto:** usa `Wrap`, `Flexible`, `Expanded` y `LayoutBuilder`; evita overflows.
7. **Verifica:** ejecuta `dart format`, `flutter analyze` y los tests relevantes del proyecto.

## Formato de respuesta

- Implementa directamente los cambios necesarios en los archivos del proyecto.
- Resume en español: archivos tocados, componentes ACUI usados, decisiones de diseño y
  verificación ejecutada. Si algo no se pudo verificar, dilo con claridad.
''';

/// Command prompt for building a screen with ACUI.
const String acuiScreenCommandMarkdown = r'''---
description: Construir o rediseñar una pantalla Flutter con Animal Crossing UI (ACUI)
---

Usa la skill `animal-crossing-ui` y aplica el sistema de diseño ACUI al siguiente objetivo:

$ARGUMENTS

Pasos:
1. Inspecciona `pubspec.yaml`, la estructura de la app y la pantalla/ruta más cercana.
2. Si `animal_crossing_ui` no está en las dependencias, añádelo con
   `flutter pub add animal_crossing_ui` (no edites lockfiles a mano).
3. Reutiliza widgets ACUI existentes (`ACUIScaffold`, `ACUICard`, `ACUIButton`,
   `ACUITextField`, `ACUITag`, `ACUIListTile`, `ACUIDataTable`, overlays, widgets de juego)
   y tokens del tema (`ACUITheme.of(context)`, `ACUISpacing`, `ACUIBorderRadius`,
   `ACUITextStyles`). No importes Material ni Cupertino en UI ACUI.
4. Implementa estados vacío/cargando/error, semántica, foco y layout responsive
   (390×844 y 1440×900).
5. Ejecuta `dart format`, `flutter analyze` y los tests relevantes.
6. Responde en español con un resumen de archivos, componentes usados y verificación.
''';

/// Wrapper for Cursor rule body derived from the skill content.
String buildAcuiCursorRule(String skillBody) {
  return '''---
description: Animal Crossing UI (ACUI) — cozy, Material-free Flutter widgets and tokens
globs: lib/**/*.dart,test/**/*.dart,example/lib/**/*.dart
alwaysApply: false
---

$skillBody''';
}
