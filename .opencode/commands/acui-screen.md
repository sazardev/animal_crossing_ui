---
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
