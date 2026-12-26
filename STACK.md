# STACK.md — Stack, tooling y quality gates

Documento operativo para agentes y contribuyentes: qué hay instalado, cómo se configura, cómo se ejecuta y qué se exige antes de commit/push. Para reglas de diseño ver `DESIGN.md`; para reglas de trabajo ver `AGENTS.md`.

## 1. Entorno y versiones

| Herramienta / paquete | Versión / restricción |
| --- | --- |
| Flutter (entorno actual) | 3.50.3 stable (revisión `493b58a7f9`, 2026-12-10) |
| Dart SDK (entorno actual) | 3.14.3 stable |
| `environment` del paquete | `sdk: ^3.10.0`, `flutter: >=3.0.0` |
| Package raíz | `animal_crossing_ui` `0.9.0` |
| Web showcase | `website/` (HTML/CSS/JS estático + demo/storybook Flutter con `/demo/` y `/storybook/`; deploy Cloudflare Worker `animal-crossing-ui`) |
| Screenshots pub.dev | `screenshots/` (4 capturas reales declaradas en `pubspec.yaml`) |
| Demo (`example/`) | `animal_crossing_ui_example` `1.0.0`, path dependency `../` |
| Storybook (`storybook/`) | `acui_storybook` `0.1.0+1`, path dependency `../`, Widgetbook `3.25.0` |
| Plataformas demo / storybook | Linux y web (scaffolding en `example/` y `storybook/`) |

### Dependencias

**Raíz (`pubspec.yaml`)**

- Runtime: `flutter` (SDK), `flutter_svg: ^2.0.10`.
- Dev: `flutter_test` (SDK), `flutter_lints: ^6.0.0`, `very_good_analysis: ">=10.0.0 <12.0.0"`.
- Assets: fuentes Nunito en `lib/src/assets/fonts/`, iconos SVG en `lib/src/assets/icons/`.

**Paquete compañero de sonido (`packages/animal_crossing_ui_sounds/pubspec.yaml`)**

- Runtime: `animal_crossing_ui` (path `../..`), `audioplayers: ^6.6.0`, `flutter` (SDK).
- `publish_to: none` mientras dependa del checkout local; assets WAV originales en
  `assets/sounds/`, generados con `dart run tool/generate_sounds.dart`.
- No forma parte del runtime de `animal_crossing_ui`: el core sigue siendo `flutter` + `flutter_svg`.

**Demo (`example/pubspec.yaml`)**

- Runtime: `animal_crossing_ui` (path `../`), `animal_crossing_ui_sounds` (path
  `../packages/animal_crossing_ui_sounds`), `flutter` (SDK), `google_fonts: ^9.0.0`.
- Dev: `flutter_lints: ^6.0.0`, `very_good_analysis: ^11.1.0`.
- `uses-material-design: false`.

**Storybook (`storybook/pubspec.yaml`)**

- Runtime: `animal_crossing_ui` (path `../`), `flutter` (SDK), `widgetbook: ^3.25.0` (catálogo/Workbench de desarrollo; requiere Flutter `>=3.44.0`).
- Dev: `flutter_test` (SDK), `very_good_analysis: ^10.0.0`.
- `uses-material-design: true` solo para el workbench de Widgetbook; los casos de uso se renderizan con `ACUIApp`, `ACUITheme` y widgets ACUI.

**Política de dependencias**

- No agregar dependencias runtime sin justificación y revisión previa; el paquete debe seguir siendo Flutter-primitives + `flutter_svg`.
- Licencias compatibles (MIT/Apache/BSD); verificar mantenimiento y tamaño.
- `pubspec.lock` se regenera con `flutter pub get`; nunca editarlo a mano.
- `flutter pub outdated` es informativo; no actualizar versiones fuera del alcance sin pedirlo.

## 2. Analyzer, linter y formatter

### `analysis_options.yaml` (raíz = fuente de verdad)

Incluye `package:very_good_analysis/analysis_options.yaml` y añade:

- **Exclusiones**: `build/**`, `example/build/**`, `example/linux/**`, `example/web/**`, `**/*.g.dart`, `**/*.freezed.dart`, `**/*.gen.dart`.
- **Modo estricto**: `strict-casts: true`, `strict-inference: true`, `strict-raw-types: true`.
- **Errores**: `missing_required_param: error`, `missing_return: error`, `invalid_annotation_target: ignore`.
- **Reglas desactivadas y motivo** (convenciones del repo / ruido histórico; no son fallos de seguridad):
  - `public_member_api_docs`: docs públicas se revisan en PR; activarlo cuando toda la API esté documentada.
  - `lines_longer_than_80_chars`: el formatter ya fija 80 columnas; se permiten strings/docs largos.
  - `one_member_abstracts`: `ACUISoundPlayer` es una interfaz pública de un solo método; `very_good_analysis` 11 eliminó la regla y desactivarla mantiene 10.x y 11.x consistentes.
  - `always_use_package_imports`: el repo usa imports relativos internos.
  - `prefer_int_literals`: Flutter usa `double` en métricas (`16.0`, etc.).
  - `directives_ordering`, `cascade_invocations`, `omit_local_variable_types`, `comment_references`, `avoid_redundant_argument_values`, `sort_constructors_first`, `sort_child_properties_last`: estilo heredado; no bloquean el gate.
  - `no_default_cases`, `avoid_returning_this`, `use_setters_to_change_properties`, `unreachable_from_main`, `join_return_with_assignment`, `leading_newlines_in_multiline_strings`: estilo heredado / APIs fluidas / strings de ejemplo.

`example/analysis_options.yaml` incluye `../analysis_options.yaml` y desactiva `discarded_futures` solo en la demo, porque los callbacks de UI lanzan navegación/diálogos sin `await` intencionalmente.

`analysis_options_custom.yaml` es legado: incluye `analysis_options.yaml` para evitar configuración duplicada.

**Estado actual:** `flutter analyze --no-pub` en raíz (incluye `example/`) y en `example/` debe terminar con **0 issues**.

### Formatter

- `dart format` sobre `lib/`, `test/`, `example/lib/` (y `example/test/` si existe), `storybook/lib/` y `storybook/test/` si existen.
- Ancho de línea 80 por defecto y comas finales explícitas (`formatter.trailing_commas: preserve` en `analysis_options.yaml`), para que el formato no cambie entre `very_good_analysis` 10.x y 11.x. El hook falla si hay archivos staged sin formatear.
- Script: `bash tool/format.sh` para formatear; `bash tool/format.sh --check` para verificar.

### Linter

- Base `very_good_analysis` (incluye seguridad, performance, tipos, async, const, colecciones, etc.) + `flutter_lints` como dependencia heredada del ecosistema (very_good es el conjunto activo).
- `// ignore:` sin explicación falla por `document_ignores`.
- No usar `// ignore_for_file` para silenciar deuda; corregir o justificar por línea.

## 3. Git hooks y scripts

Los hooks viven versionados en `.githooks/` y se activan con:

```bash
bash tool/install-hooks.sh   # git config core.hooksPath .githooks
```

En un clon nuevo hay que ejecutarlo una vez. Verificar con `git config --get core.hooksPath` (debe responder `.githooks`).

| Script / hook | Qué hace |
| --- | --- |
| `tool/format.sh [--check]` | Formatea o verifica `lib`, `test`, `example/lib`, `example/test`, `storybook/lib`, `storybook/test` y `packages/animal_crossing_ui_sounds/{lib,test,tool}`. |
| `tool/security_scan.sh [--staged]` | Bloquea archivos sensibles (`.env*`, `.secrets/`, `*.pem`, `*.key`, `id_rsa`, etc.) y patrones de secretos (llaves privadas, AWS, GitHub, Slack, OpenAI, Google API, Stripe, asignaciones genéricas). |
| `tool/file_budget.sh [--staged]` | Valida presupuestos de líneas: `lib/**` ≤ 500, `example/lib/**` y `storybook/lib/**` ≤ 800, `test/**`, `example/test/**` y `storybook/test/**` ≤ 1200. `tool/file_budget_allowlist.txt` contiene deuda legacy (demo pages largas) y no debe crecer sin plan. |
| `tool/check.sh` | Gate completo: formato, analyze raíz/example/storybook/paquete de sonido, tests raíz, storybook y paquete de sonido (excluye `_visual_audit_test.dart`), security scan, file budgets. |
| `tool/install-hooks.sh` | Configura `core.hooksPath` y permisos de ejecución. |
| `.githooks/pre-commit` | Sobre archivos staged: security scan, `dart format --set-exit-if-changed` de Dart staged, file budgets y `flutter analyze --no-pub`. |
| `.githooks/pre-push` | Ejecuta `tool/check.sh` completo. |

**Notas importantes**

- `tool/check.sh` ejecuta tests explícitamente excluyendo `test/_visual_audit_test.dart` porque esa auditoría depende de goldens externos (`/tmp/opencode/shots`). Para trabajo visual: `flutter test test/_visual_audit_test.dart` y revisar diferencias manualmente.
- Los hooks no deben saltarse con `--no-verify`; si fallan, se corrige el código o se documenta el fallo preexistente.
- Los scripts usan `bash`, `git`, `dart`, `flutter` y utilidades estándar (`grep`, `find`, `wc`); no requieren Node/Python.

## 4. Comandos de desarrollo

```bash
# Desde la raíz
flutter pub get
(cd example && flutter pub get)
(cd storybook && flutter pub get)
(cd packages/animal_crossing_ui_sounds && flutter pub get)

# Calidad
bash tool/format.sh
flutter analyze --no-pub
(cd example && flutter analyze --no-pub)
(cd storybook && flutter analyze --no-pub)
(cd packages/animal_crossing_ui_sounds && flutter analyze --no-pub)
flutter test --no-pub
(cd storybook && flutter test --no-pub)
(cd packages/animal_crossing_ui_sounds && flutter test --no-pub)
bash tool/check.sh

# Demo
cd example
flutter run -d linux
flutter run -d chrome
flutter build web --release
flutter build linux --debug

# Storybook (Widgetbook)
cd storybook
flutter run -d chrome
flutter run -d linux
flutter build web --release
```

Gate rápido antes de terminar una edición:

```bash
dart format lib test example/lib storybook/lib storybook/test && flutter analyze --no-pub
```

Gate completo (pre-push):

```bash
bash tool/check.sh
```

## 5. Estructura del repositorio

```text
lib/
  animal_crossing_ui.dart          # Barrel/API pública
  src/
    core/                          # ACUIApp, ACUITheme
    theme/                         # Tokens, paleta, texto, motion y presets
    utils/                         # Responsive, validators, layouts, painters, transiciones
    widgets/<componente>/          # Un widget público por carpeta; parts/ para estilo/piezas
example/                           # Demo app (Linux + web)
  lib/pages/                       # Páginas de demostración
  lib/widgets/demo_layout.dart     # Helpers de layout de la demo (DemoScroll, ResponsiveGrid)
packages/
  animal_crossing_ui_sounds/       # Paquete compañero opcional (audioplayers + pack WAV original)
storybook/                         # Catálogo Widgetbook (app separada, Linux + web)
  lib/main.dart                    # Entrypoint del catálogo
  lib/src/storybook_*.dart         # App, addons, directorios y canvas de stories
  lib/src/stories/                 # Casos de uso agrupados por dominio
  test/                            # Smoke test y render de todas las stories
test/                              # Tests de widgets/unidades y auditoría visual manual
tool/                              # Scripts de calidad, formato, seguridad, hooks
.githooks/                         # pre-commit y pre-push versionados
doc/                               # Catálogo Markdown de componentes (doc/components/)
website/                           # Web showcase + demo y storybook compilados para Cloudflare
screenshots/                       # Capturas reales usadas en pub.dev y README
```

## 6. CI

`.github/workflows/ci.yml` ejecuta en Ubuntu con Flutter stable: `flutter pub get` en raíz, `example/`, `storybook/` y `packages/animal_crossing_ui_sounds/`, formato con `bash tool/format.sh --check`, `flutter analyze` de raíz/example/storybook/paquete de sonido, `flutter test --coverage` de la librería, `flutter test` del storybook y del paquete de sonido, y publica cobertura. Permisos `contents: read` y concurrencia cancelable.

Recomendación: mantener CI alineado con `bash tool/check.sh` (mismos comandos, más `security_scan` y `file_budget` si se desea bloquear secretos/tamaños en PR).

## 7. Troubleshooting

- **`flutter analyze` falla con `uri_does_not_exist` o paquetes faltantes:** ejecutar `flutter pub get` en raíz, `(cd example && flutter pub get)` y `(cd storybook && flutter pub get)`.
- **El storybook no arranca o falla el analyze:** confirmar Flutter `>=3.44.0` (requisito de Widgetbook `3.25.0`) y ejecutar `(cd storybook && flutter pub get)`.
- **El hook no corre:** verificar `git config --get core.hooksPath`; reinstalar con `bash tool/install-hooks.sh`.
- **`dart format --set-exit-if-changed` falla en staged:** ejecutar `bash tool/format.sh`, revisar `git diff` y re-stagear.
- **`file_budget.sh` falla:** dividir el archivo en `parts/` o widgets colaboradores; no agregar allowlist sin plan.
- **`security_scan.sh` marca falso positivo en doc/código:** reformular el ejemplo para no incluir el literal completo; no desactivar el hook.
- **Visual audit difiere:** los goldens viven fuera del repo y dependen del entorno/fuentes; regenerar o revisar manualmente, no bloquear el gate estándar por ello.
- **Empieza a fallar `very_good_analysis` tras actualizar dependencias:** revisar reglas nuevas, corregir o justificar override en `analysis_options.yaml` con comentario.
