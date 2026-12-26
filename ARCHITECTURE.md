# Arquitectura de Animal Crossing UI

La librería está organizada por capas con dependencias en un solo sentido:
`theme → utils → feedback → widgets → core/barrel`. Ningún widget define
colores, duraciones o curvas mágicas inline: todo sale de tokens centrales.
La capa `feedback/` define eventos de sonido semánticos (`ACUISound`),
`ACUISoundPlayer`, `ACUISoundScope` y el helper `ACUISounds`; el core no
depende de ningún plugin de audio (el player opcional vive en
`packages/animal_crossing_ui_sounds`).

## Capas

```
lib/
├── animal_crossing_ui.dart      # API pública (barrel ordenado por dominio)
├── main.dart                    # demo mínima
└── src/
    ├── core/                    # ACUIApp, ACUITheme y rutas modales compartidas
    ├── feedback/                # ACUISound, ACUISoundPlayer, ACUISoundScope, ACUISounds
    ├── theme/                   # Design tokens y presets
    │   ├── acui_colors.dart             # paleta base + alias legacy
    │   ├── acui_palette.dart            # 12 tonos de isla (Card/Tag/Badge)
    │   ├── acui_reference_tokens.dart   # colores semánticos de componentes + notice tones
    │   ├── acui_color_utils.dart        # darken/lighten/contraste
    │   ├── acui_motion.dart             # curvas y duraciones (ACUIAnimations)
    │   ├── acui_spacing.dart / acui_text_styles.dart / acui_border_radius.dart / acui_shadows.dart (utils)
    │   └── presets/                     # un archivo por grupo de presets
    ├── utils/                   # painters, layouts, responsive, transiciones
    │   ├── painters/                    # painters atómicos por responsabilidad
    │   ├── transitions/                 # transiciones básicas y juguetonas
    │   └── acui_*.dart                  # barrels de compatibilidad
    └── widgets/
        ├── common/              # primitivas compartidas (hover, notice, selección, blob)
        ├── dialogs/             # modal route/surface/button compartidos
        └── <componente>/
            ├── acui_<componente>.dart   # widget público + estado de interacción
            └── parts/                   # widgets privados vía `part`
                ├── *_style.dart         # resolución pura de estilos (sin BuildContext)
                ├── *_parts.dart         # sub-widgets / painters del componente
                └── *_painters.dart
```

## Reglas de diseño aplicadas

1. **Single Responsibility**: cada archivo hace una sola cosa.
   - `*_style.dart` / `*_style_resolver`: convierte tema + flags + estado de
     interacción en colores/sombras/métricas. No construye widgets.
   - `*_parts.dart` / `*_painters.dart`: sub-widgets y `CustomPainter` puros.
   - Archivo principal: estado de interacción y composición.
2. **Open/Closed**: los botones extienden su estilo por variantes
   (`button_*_variants.dart`) sin tocar el widget base; los temas nuevos se
   añaden como funciones privadas en `theme/presets/` y se exponen por
   `ACUIThemePresets`.
3. **Dependency Inversion / centralización**:
   - colores semánticos en `ACUIReferenceColors` y `ACUIColors`;
   - motion en `ACUIAnimations` (`theme/acui_motion.dart`);
   - sombras/radios en `ACUIShadows` / `ACUIBorderRadius`;
   - overlays en `ACUIModalRoute`, `ACUIModalSurface`, `ACUIModalButton`,
     `ACUIHoverBuilder`, `ACUINoticeCard`.
4. **Modularidad**: ningún archivo supera ~250 líneas de código; los
   componentes grandes se dividen con `part`/`part of` para mantener la API
   pública intacta mientras la implementación queda separada.
5. **Compatibilidad**: los imports históricos (`utils/acui_animations.dart`,
   `utils/acui_painters.dart`, `dialogs/acui_modal_parts.dart`,
   `drawer/acui_drawer.dart`, `menu/acui_menu.dart`, `toast/acui_toast.dart`)
   siguen existiendo como barrels que re-exportan los módulos nuevos.

## Storybook (desarrollo)

El catálogo visual vive en una app Flutter separada en `storybook/` y usa
[Widgetbook](https://widgetbook.io) `3.25.0` (dev tooling, no runtime del paquete):

```
storybook/
├── lib/
│   ├── main.dart                     # runApp(StorybookApp)
│   └── src/
│       ├── storybook_app.dart        # Widgetbook + header + directorios
│       ├── storybook_addons.dart     # Viewport, 30 temas ACUI (15 presets × light/dark), TextScale, Zoom, Inspector
│       ├── storybook_canvas.dart     # StoryCanvas, StorySection, StoryWrap, StoryCaption
│       ├── storybook_icons.dart      # Glifos MaterialIcons sin importar material.dart
│       ├── storybook_labels.dart     # Etiquetas legibles para knobs
│       ├── storybook_directories.dart# Árbol de 6 categorías (incluye Foundations & Primitives)
│       └── stories/<dominio>/        # 74 componentes y 146 casos de uso
└── test/storybook_app_test.dart      # Cobertura de catálogo + render desktop/móvil + interacciones
```

- Los previews usan `ACUIApp` como `appBuilder` y `ThemeAddon<ACUIThemeData>` con presets ACUI;
  no se importa Material en las stories (solo el workbench interno de Widgetbook lo usa).
- Cada componente registra `WidgetbookComponent` con casos de uso `Playground`, `States` o
  `Gallery`; los knobs se leen con `context.knobs` dentro del builder del use case.
- El gate `tool/check.sh` ejecuta `flutter analyze` y `flutter test` también en `storybook/`.

## Añadir un componente

1. Crear `widgets/<nombre>/acui_<nombre>.dart` con el widget público.
2. Si tiene lógica visual, crear `parts/<nombre>_style.dart` con el resolver.
3. Mover painters/sub-widgets a `parts/`.
4. Añadir un test en `test/<dominio>_test.dart` (los helpers viven en
   `test/helpers/test_helpers.dart`).
5. Exportarlo en el grupo correspondiente de `animal_crossing_ui.dart`.
6. Añadir su story en `storybook/lib/src/stories/` y registrarla en
   `storybook_directories.dart`.
7. Documentarlo en `doc/components/` (página de su familia + índice en
   `doc/components/README.md`).
