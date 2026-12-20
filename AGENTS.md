# AGENTS.md — Guía para agentes de código

Este archivo define cómo trabajar en **Animal Crossing UI** (`animal_crossing_ui`) sin romper la API, la estética ni la calidad del proyecto. Aplica a `lib/`, `example/`, `test/`, `tool/` y documentación.

> **Lectura obligatoria antes de editar:**
> 1. `AGENTS.md` (este archivo)
> 2. `DESIGN.md` (sistema visual y de experiencia, referencias y reglas de fidelidad)
> 3. `STACK.md` (entorno, dependencias, analyzer, hooks y comandos)
> 4. `ARCHITECTURE.md` (capas y estructura real del código)
> 5. `SECURITY.md` (reporte de vulnerabilidades)
>
> Para detalle visual ampliado: `PHILOSOPHY.md`. Para contribución humana: `CONTRIBUTING.md`.

## 0. Perfil agente y recursos ACUI

Este repositorio es una librería Flutter **Material-free / Cupertino-free** con identidad Animal Crossing (pergamino, menta, marrón cálido, amarillo sol, sombras apiladas, 0 gradientes). Para trabajar como agente:

- **Skill del repo:** `.opencode/skills/animal-crossing-ui/SKILL.md` (la misma que instala el CLI en proyectos consumidores). Léela antes de tocar UI.
- **Subagente:** `.opencode/agents/acui-designer.md` (diseño/implementación de pantallas ACUI).
- **Comando:** `/acui-screen <objetivo>` (`.opencode/commands/acui-screen.md`).
- **Setup consumidor en un comando:** `dart run animal_crossing_ui:setup_agent --target all` (o `auto`, `opencode`, `claude`, `cursor`, `codex`; `--dry-run` disponible).
- **Recursos públicos para LLMs/agentes:** https://animal-crossing-ui.sazardev.stream/llms.txt · `/llms-full.txt` · `/agents.md` · `/skills/animal-crossing-ui/SKILL.md` · `/.well-known/agents.json`.
- **Web:** https://animal-crossing-ui.sazardev.stream (demo en `/demo/`, Widgetbook en `/storybook/`; diseño plano sin gradientes).
- **Catálogo de componentes:** `doc/components/` (índice en `doc/components/README.md`).
- **Gate completo:** `bash tool/check.sh`. Web: `bash website/build.sh --skip-flutter` para preview y `(cd website && wrangler deploy)` para publicar.

## 1. Reglas no negociables

1. **No usar Material ni Cupertino en `lib/`.** Solo primitivas de Flutter (`widgets.dart`, `painting.dart`, etc.), tokens ACUI y `flutter_svg` cuando aplique.
2. **No hardcodear colores, sombras, duraciones, curvas, radios ni espaciados** dentro de widgets. Usar `ACUITheme.of(context)`, `ACUIReferenceColors`, `ACUIIslandColor`, `ACUISpacing`, `ACUIBorderRadius`, `ACUIShadows`, `ACUIAnimations` y `ACUITextStyles`.
3. **No secretos en el repo.** Nunca leer ni copiar `.env`, `.secrets/`, claves privadas, tokens ni credenciales. Variables de entorno o archivos fuera de git. El hook de seguridad bloqueará commits con secretos.
4. **No tocar lockfiles ni archivos generados a mano.** `pubspec.lock`, `build/`, `.dart_tool/`, `*.g.dart`, `*.freezed.dart`, `*.gen.dart` se regeneran con las herramientas (`flutter pub get`, build_runner, etc.).
5. **No hacer commit ni push sin que el usuario lo pida en esa sesión.** No usar `--force`, `--no-verify`, `reset --hard` ni sobrescribir trabajo ajeno.
6. **No archivos gigantes.** Respetar el presupuesto de tamaño y dividir por responsabilidad (ver tabla de presupuestos).
7. **No deshabilitar reglas de análisis sin justificación.** Si un `// ignore:` es inevitable, debe llevar explicación en la misma línea o inmediatamente arriba (`document_ignores` está activo).
8. **No copiar assets, fuentes, arte ni código propietario de Nintendo** ni de repos de terceros sin licencia compatible. Ver `DESIGN.md` → propiedad intelectual.

## 2. Flujo de trabajo de un agente

1. **Leer** los archivos obligatorios y el `AGENTS.md` más cercano si existe. Revisar el estado de git; no mezclar cambios del usuario con los propios.
2. **Entender** el flujo y los componentes existentes. Reutilizar primitivas ACUI antes de crear widgets nuevos. Respetar capas de `ARCHITECTURE.md`.
3. **Diseñar el cambio pequeño y modular**: un widget/archivo por responsabilidad, API pública mínima, sin romper compatibilidad.
4. **Implementar** con tokens, estados (default/hover/pressed/focus/disabled/loading), accesibilidad y rendimiento.
5. **Actualizar pruebas, demo y docs** cuando cambie comportamiento o API.
6. **Verificar** ejecutando el gate correspondiente:
   - Rápido: `dart format lib test example/lib && flutter analyze --no-pub`
   - Completo: `bash tool/check.sh` (equivale a pre-push)
7. **Reportar** qué se ejecutó y el resultado. Si hay un fallo preexistente, reportarlo, no “arreglarlo” de paso.

## 3. Comandos esenciales

| Objetivo | Comando |
| --- | --- |
| Dependencias (raíz, example y storybook) | `flutter pub get` y `(cd example && flutter pub get)` y `(cd storybook && flutter pub get)` |
| Formatear | `bash tool/format.sh` (o `dart format lib test example/lib storybook/lib storybook/test`) |
| Verificar formato | `bash tool/format.sh --check` |
| Analizar | `flutter analyze --no-pub`, `(cd example && flutter analyze --no-pub)` y `(cd storybook && flutter analyze --no-pub)` |
| Tests | `flutter test --no-pub` y `(cd storybook && flutter test --no-pub)` |
| Gate completo | `bash tool/check.sh` |
| Instalar hooks | `bash tool/install-hooks.sh` |
| Demo Linux / web | `cd example && flutter run -d linux` / `flutter run -d chrome` |
| Storybook Linux / web | `cd storybook && flutter run -d linux` / `flutter run -d chrome` |
| Builds demo | `cd example && flutter build web --release` / `flutter build linux --debug` |
| Build storybook web | `cd storybook && flutter build web --release` |
| Auditoría visual manual | `flutter test test/_visual_audit_test.dart` (requiere goldens en `/tmp/opencode/shots`; fuera del gate estándar) |

## 4. Estándares de código

### SOLID y modularidad

- **Single Responsibility**: un widget público o una pieza visual por archivo. Los estilos puros van en `parts/*_style.dart`; sub-widgets y painters en `parts/*_parts.dart` / `*_painters.dart` usando `part`/`part of`. Las decisiones de estilo no construyen widgets; los widgets no calculan paletas inline.
- **Open/Closed**: extender variantes por archivos de variantes (`button_*_variants.dart`, `state`/`variant` enums) sin llenar el widget base de condicionales. Temas nuevos = funciones privadas en `theme/presets/` expuestas desde `ACUIThemePresets`.
- **Liskov / API consistente**: mismos nombres y semántica para props equivalentes (`onPressed`, `onChanged`, `isSelected`, `padding`, `borderRadius`, `backgroundColor`). No cambiar el significado de una prop existente.
- **Interface Segregation**: props opcionales y específicas; no agregar parámetros “navaja suiza”. Preferir composición (`child`, `leading`, `trailing`, `content`) a docenas de flags.
- **Dependency Inversion / centralización**: el tema, tokens, hover, overlays modales, notices y helpers responsive se consumen desde abstracciones compartidas (`ACUITheme`, `ACUIHoverBuilder`, `ACUIModalRoute`, `ACUIResponsive`, etc.), no desde constantes duplicadas.

### Presupuestos de tamaño y complejidad

| Ámbito | Objetivo | Límite duro (hook) |
| --- | --- | --- |
| `lib/src/**/*.dart` | ≤ 300–350 líneas | **500 líneas** |
| `example/lib/**/*.dart` | ≤ 400 líneas | **800 líneas** (legacy en allowlist) |
| `test/**/*.dart` | ≤ 500 líneas | 1200 líneas |
| Método / `build` | ≤ 50–60 líneas | dividir si supera ~80 |
| Parámetros posicionales | ≤ 2; preferir nombrados | — |

- Si un archivo llega al límite, extraer `parts/` o un widget colaborador; no comprimir código.
- No agregar entradas nuevas a `tool/file_budget_allowlist.txt` sin plan de división.
- Evitar lógica de negocio dentro de `build()`; extraer helpers puros/privados.

### Convenciones Dart/Flutter

- Widgets públicos con prefijo **`ACUI`**, constructor `const` cuando sea posible, `super.key`.
- Campos `final`; usar `const` en constructores literales y widgets hijos estáticos (rendimiento).
- Nombres descriptivos en inglés para API/código; docs y demo pueden estar en español.
- Dartdoc (`///`) en APIs públicas: contrato, props, ejemplo breve y notas de accesibilidad cuando aplique.
- Evitar `dynamic`; tipar callbacks, modelos y datos (`strict-casts`, `strict-inference`, `strict-raw-types` activos).
- No usar `!` salvo invariante demostrado; preferir `?.`, `??`, pattern matching o guardas.
- `async`: comprobar `mounted`/`context.mounted` tras `await`; no dejar futuros sin manejar en librería (usar `unawaited` solo con intención).
- `dispose()` obligatorio para `TextEditingController`, `FocusNode`, `AnimationController`, `Timer`, `StreamSubscription` y listeners.
- No `print`/`debugPrint` en `lib/`; usar callbacks, estados o `FlutterError.reportError` si es un error real.
- Errores claros y accionables; no silenciar excepciones.

## 5. Seguridad y protección

- Validar y sanear entradas en el borde del sistema; no confiar en datos externos. En widgets, props como `maxLines`, `maxLength`, callbacks y controladores deben manejar nulos/vacíos sin crashear.
- Nunca interpolar datos no confiables en rutas, comandos, HTML o URIs sin escape/validación.
- Dependencias nuevas: justificar necesidad, preferir las existentes, verificar licencia y mantenimiento. Runtime mínimo (`flutter`, `flutter_svg` en lib; `google_fonts` solo demo).
- No incluir `// ignore` para ocultar errores de seguridad o tipos.
- Respetar `SECURITY.md`: vulnerabilidades se reportan en privado, no en issues públicos.
- Los hooks ejecutan `tool/security_scan.sh`: bloquea archivos tipo `.env*`, `.secrets`, llaves privadas y patrones de tokens. Si el scan falla, se corrige la causa; no se evade con `--no-verify`.

## 6. Rendimiento

- Widgets `const`, listas `ListView.builder`/slivers para volúmenes grandes, `RepaintBoundary` solo donde se mida beneficio, `CustomPainter` con `shouldRepaint` correcto.
- Evitar rebuilds amplios: `AnimatedBuilder` acotado, `ValueListenableBuilder`/`Listenable` locales, no `setState` global para hover si un widget hijo puede gestionarlo.
- Preferir `AnimatedContainer`/`TweenAnimationBuilder`/`AnimationController` con `dispose`; no animar `Opacity` costoso innecesariamente ni usar `Clip` excesivo.
- Evitar `MediaQuery` en widgets hoja cuando `LayoutBuilder` resuelve el layout; usar `ACUIResponsive` en páginas/secciones.
- Evitar overflows: probar en 390×844 y 1440×900 como mínimo. Usar `Wrap`, `Flexible`/`Expanded`, `FittedBox` y grids responsivos.
- No crear controladores dentro de `build()` (fugas); no recalcular listas costosas en cada build sin memoización local.
- Respetar `MediaQuery.of(context).disableAnimations` en componentes nuevos con movimiento relevante.

## 7. Reglas de la demo (`example/`)

- La demo es una vitrina limpia: **sin emojis decorativos ni iconos de relleno** en chrome/textos/datos. Los componentes de la librería que internamente usen glifos deben tratarse con criterio; no agregar ruido nuevo.
- **Usar los componentes ACUI de forma nativa**: `ACUISection`, `ACUIDrawer`/`showACUIDrawer`, `ACUICard(onTap:, hoverable:)`, `ACUIListTile`, `ACUITextField(status:, allowClear:)`, `ACUIChip`, `ACUITabBar`, `ACUILayouts.*`, `ACUIScaffold` en los ejemplos.
- No duplicar chrome: el shell de la demo ya aporta navegación; las páginas no deben añadir otro `ACUIScaffold` completo salvo los ejemplos que lo demuestran.
- Layout desktop-first y responsive: usar `DemoScroll`, `ResponsiveGrid`, `DemoPageHeader` (`example/lib/widgets/demo_layout.dart`); grids con `LayoutBuilder`; máximo ~1120–1200 px de contenido.
- Evitar `Row` con hijos que no cedan espacio; preferir `Wrap` o `Expanded`. Probar en móvil (390) y desktop (1440) y verificar que no haya overflows.
- Mantener cada página de demo enfocada; si una página crece > 800 líneas, dividir en widgets/archivos.

## 8. Tests y verificación

- Todo bug fix o comportamiento nuevo debe tener test en `test/<dominio>_test.dart` usando `test/helpers/test_helpers.dart`.
- Cada componente nuevo o cambio de API debe reflejarse en el catálogo Widgetbook (`storybook/lib/src/stories/` + `storybook_directories.dart`); sus tests viven en `storybook/test/` y los ejecuta también `tool/check.sh`.
- Tests de widgets: interacción (tap/change/focus), estados (disabled/loading/error), tema claro/oscuro y tamaños representativos.
- Añadir tests de regresión de layout/overflow para filas/grids nuevos cuando aplique.
- `test/_visual_audit_test.dart` es una auditoría visual manual con goldens fuera del repo (`/tmp/opencode/shots`); no forma parte de `tool/check.sh` porque depende de artefactos externos. Si se toca diseño, ejecutarla localmente y actualizar/revisar goldens cuando corresponda.
- El gate `tool/check.sh` debe pasar: formato, ambos análisis (raíz y example), tests (sin visual audit), security scan y presupuestos de archivos.

## 9. Git y commits

- Commits en **Conventional Commits**: `feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`, `ci:`, `style:`. Breaking change con `!` o footer `BREAKING CHANGE:`.
- Releases: `dart tool/changelog.dart release X.Y.Z --write` genera la sección de `CHANGELOG.md` desde los commits; el workflow `Release` publica las notas del GitHub Release al empujar el tag `vX.Y.Z`.
- Un cambio lógico por commit/PR; incluir tests y docs relacionados.
- Hook pre-commit: scan de secretos, formato de archivos Dart staged, analyzer y presupuestos de archivos.
- Hook pre-push: `tool/check.sh` completo.
- Si el usuario pide commit, hacer `git add` solo de archivos propios y revisar `git status`/`git diff` antes. Nunca push sin petición explícita.

## 10. Checklist de “terminado”

- [ ] Leí `DESIGN.md` y `STACK.md` y respeté tokens/arquitectura.
- [ ] No hay Material/Cupertino ni estilos hardcodeados en `lib/`.
- [ ] Archivos dentro de presupuesto; lógica extraída si creció.
- [ ] API pública documentada (dartdoc) y componente añadido a `doc/components/`; sin `dynamic` innecesario; `const` donde aplica.
- [ ] Manejo de `mounted`, `dispose`, errores y estados vacíos/cargando/deshabilitado.
- [ ] Accesibilidad: foco visible, semántica, contraste razonable, targets ≥ 44 px, movimiento reducido.
- [ ] Demo actualizada (si aplica) sin ruido visual, responsive y usando componentes nativos.
- [ ] Tests añadidos/actualizados.
- [ ] `bash tool/check.sh` en verde (o fallos preexistentes reportados con evidencia).
- [ ] Sin secretos, archivos temporales, lockfiles editados a mano ni cambios ajenos mezclados.

<!-- acui-agent:start -->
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
<!-- acui-agent:end -->
