# DESIGN.md — Sistema de diseño Animal Crossing UI

Guía de dirección de arte, experiencia, layout, movimiento y fidelidad para **Animal Crossing UI**. No es solo un catálogo de componentes: define cómo se ve, se siente, se acomoda y se mueve una interfaz inspirada en *Animal Crossing: New Horizons* (ACNH), qué se copia con precisión (principios, proporciones, ritmo, paleta, comportamiento) y qué **no** se copia (assets, fuentes ni arte propietario).

> Documentos relacionados: `PHILOSOPHY.md` (tratado visual extenso), `ARCHITECTURE.md` (capas y `parts/`), `AGENTS.md` (reglas de trabajo), `STACK.md` (tooling y gates).

---

## 1. Objetivo de fidelidad

Buscamos que una pantalla construida con ACUI se reconozca inmediatamente como “Animal Crossing” por su **calidez, artesanía y ritmo**, no por pegar logos o personajes:

- **Sensación**: isla acogedora, papel crema, bordes cálidos, formas redondeadas, profundidad apilada tipo juguete, movimiento corto y suave, feedback táctil y sonoro (conceptualmente).
- **Nivel de copia**: se reproducen **patrones de layout, anatomía de componentes, proporciones, escalas de espaciado, paleta y curvas de animación**. Se **reinterpretan** texturas, ilustraciones e iconografía con recursos propios/open-source.
- **No es un clon literal de assets**: no se incluyen capturas, sprites, tipografías propietarias, sonidos ni logos de Nintendo. Las referencias sirven para ingeniería inversa de decisiones de diseño.

### Principio rector

> “¿Esto hace que la persona se sienta bienvenida y en calma, con ganas de explorar?” — adaptado de `PHILOSOPHY.md`.

Toda decisión debe pasar tres filtros: **legibilidad**, **suavidad emocional** y **coherencia de isla** (misma paleta, mismo radio, mismo ritmo de movimiento).

---

## 2. Fuentes, repos y referencias (destilación)

Las siguientes fuentes se usaron para destilar el lenguaje visual y de interacción. Se citan como referencia de estudio; respetar sus licencias y términos.

### 2.1 Galerías de UI e imágenes de referencia

| Fuente | Qué aporta | Uso en ACUI |
| --- | --- | --- |
| [Game UI Database — Animal Crossing: New Horizons](https://www.gameuidatabase.com/gameData.php?id=606) | Capturas y videos de Title/Settings, diálogo y elección, modales de tutorial, inventario/crafteo, HUD (minimapa, reloj), customización, logros, correo, diseño de patrones. También filtros por estilo (`Art & Vector`, `Flat`, `Hand-Painted`, `Paper`, `Wood`) y patrones de layout. | Referencia principal de **arquitectura de pantallas**, jerarquía de HUD, flujos de menús y proporciones de overlays. **Términos del sitio prohíben usar su contenido para generación de assets/ML**; solo se enlaza y se estudia el patrón, no se copian imágenes. |
| [Interface In Game — ACNH](https://interfaceingame.com/games/animal-crossing-new-horizons/) | Colección categorizada: [NookPhone](https://interfaceingame.com/screenshots/animal-crossing-new-horizons-nookphone/) (28), [Inventory](https://interfaceingame.com/screenshots/animal-crossing-new-horizons-inventory/) (15), [Recipes inventory](https://interfaceingame.com/screenshots/animal-crossing-new-horizons-recipes-inventory/) (80), [Dialogue](https://interfaceingame.com/screenshots/animal-crossing-new-horizons-dialogue/) (8), [Passport](https://interfaceingame.com/screenshots/animal-crossing-new-horizons-passport/), [Loader](https://interfaceingame.com/screenshots/animal-crossing-new-horizons-loader/), [Postcard](https://interfaceingame.com/screenshots/animal-crossing-new-horizons-postcard/), [You got Nook Miles](https://interfaceingame.com/screenshots/animal-crossing-new-horizons-you-got-nook-miles/). | Referencia de **anatomía de inventario**, NookPhone, diálogo, loaders y overlays de recompensa. Útil para checklist de estados y composición. |
| [UX Collective — “Animal Crossing: delight by design”](https://uxdesign.cc/animal-crossing-delight-by-design-e2c0a1a4d462) | Análisis de UX: símbolos universales, onboarding gamificado, “animalese”, sonido por acción, NookPhone como metáfora de iPhone (grid de iconos redondeados + badges de notificación). Incluye imagen de menú tipo iPhone. | Justifica **metáforas familiares**, feedback multisensorial, badges, progresión y tono amable. |
| [Medium — “Animal Crossing and Information Architecture” (Becky Schmader)](https://medium.com/@bschmader/animal-crossing-and-information-architecture-d34639d0630e) | Estudio de arquitectura de información en inventarios: categorías, etiquetas, ordenamiento, búsqueda, consistencia entre inventarios. | Reglas de **organización de datos**, filtros, etiquetas claras, tabs y tablas. |
| [UX Collective/PatternFly — “Crossing a line? A case study of ACNH’s UX”](https://medium.com/patternfly/crossing-a-line-a-case-study-of-animal-crossing-new-horizons-ux-3a670676fd05) | Caso de estudio de flujos y fricción en la experiencia de juego. | Criterios de **reducir pasos**, feedback claro y consistencia de acciones. |
| [Ena Kim — ACNH UX/UI Case Study](https://www.enakim.com/animalcrossing.html) | Style guide de rediseño: tipografía, iconografía, componentes, wireframes, pruebas de accesibilidad/color blindness. | Checklist de **accesibilidad**, sistema visual y consistencia. |
| [Faustine Lin — ACNH Redesign](https://www.faustinelin.com/animalcrossing) / [Designflux — Redesigning UX/UI](https://www.designflux.com/portfolio-uxui-animal-crossing) | Descomposición de flujos (inventario, mapa, quest) y rediseños. | Patrones de **flujo y jerarquía**. |

### 2.2 Tipografía, color y paletas

| Fuente | Qué aporta | Decisión ACUI |
| --- | --- | --- |
| [Fonts In Use — ACNH](https://fontsinuse.com/uses/51354/animal-crossing-new-horizons) | El logo usa **Rat Fink Heavy**; el tagline “New Horizons” usa **Ministry**; textos de diálogo/UI usan **Seurat**. | No se empaquetan fuentes propietarias. ACUI usa **Nunito** (open-source, humanista redondeada, 5 pesos) como sustituto coherente y con licencia. |
| [Fonts In Use / Reddit / @Fontendou](https://fonten.do/Fontendou/status/1252942631006605313/) | La fuente de diálogo de ACNH se identifica como **FOT-Rodin Wanpaku Pro EB** (Fontworks; comentarios de reutilización de glifos latinos). | Se usa como referencia de **peso/redondez** de diálogo; no se distribuye. Nunito Bold/Black + tracking bajo cumple el rol. |
| [Color Hex — ACNH palette #95498](https://www.color-hex.com/color-palette/95498) | Paleta comunitaria: `#9dffb0`, `#81f1f7`, `#fffffa`, `#c48d3f`, `#fff563`. | Referencia de **pasteles menta/cielo y crema cálida**; inspira la familia de acentos y la calidez general. |
| [Color Hex — ACNH palette #1017697](https://www.color-hex.com/color-palette/1017697) | Paleta comunitaria: `#56ba5a`, `#0cc6b8`, `#fdc0c7`, `#f8f4c7`, `#8b9df2`. | Confirma el **teal vibrante** (`#0CC0B5` en ACUI es casi idéntico a `#0cc6b8`), verdes, rosa pastel, crema y azul lavanda. |
| [Reddit — Design app base palettes](https://www.reddit.com/r/AnimalCrossing/comments/flfkvu/the_animal_crossing_new_horizons_design_app_base/) | 14 paletas base de la app de diseño de ACNH (colores de patrones). | Inspira `ACUIIslandColor` (12 tonos) y la regla de **paletas pastel limitadas**. |
| [Lospec — Animal Crossing Pattern Palette](https://lospec.com/palette-list/animal-crossing-pattern-palette) | Lista de paleta de patrones. | Referencia para futuras paletas de patrones/arte, no como assets. |

> **Nota**: los hex de color-hex/Reddit son extracciones comunitarias, no valores oficiales de Nintendo. ACUI mantiene su propia paleta documentada en código (`ACUIColors`, `ACUIIslandColor`, `ACUIReferenceColors`) derivada de esas familias cromáticas.

### 2.3 Repositorios de referencia (estudio de patrones, no copia)

| Repo | Qué observar | Licencia / precaución |
| --- | --- | --- |
| [IdreesInc/NookPhone](https://github.com/IdreesInc/NookPhone) | Mockup web del NookPhone: rejilla de apps, proporciones, marco del teléfono, badges. | MIT; aun así no copiar assets de Nintendo; usar solo el layout/idea de rejilla. |
| [ToughNutToCrack/AnimalCrossingUI](https://github.com/ToughNutToCrack/AnimalCrossingUI) | UI de customización de personaje en Unity: flujo, selección, previews. | Sin licencia declarada → **solo lectura/estudio**, no reutilizar código. |
| [qxdqhr/sa2kit-ui](https://github.com/qxdqhr/sa2kit-ui) | Kit multi-plataforma inspirado en ACNH (Web/Electron/RN/Taro): componentes y theming. | Verificar licencia antes de reutilizar; usar como benchmark de catálogo. |
| [Dimillian/ACHNBrowserUI](https://github.com/Dimillian/ACHNBrowserUI) | App compañera SwiftUI: navegación, listas, detalle, iconografía y datos. | Apache-2.0; referencia de UX, no copiar assets. |
| [sazardev/animal_crossing_ui](https://github.com/sazardev/animal_crossing_ui) | Este paquete: tokens, widgets, demo. | MIT. |

### 2.4 Protocolo de destilación para nuevas referencias

Cuando se agregue una referencia nueva (captura, video, repo, artículo):

1. **Registrar** URL, tipo (UI kit, video, análisis, paleta), fecha de consulta y qué se quiere extraer.
2. **Separar capas**: layout/grid → jerarquía → componentes → tokens (color, type, spacing, radius, shadow, motion) → feedback/estado.
3. **Medir** (si hay captura): proporciones relativas, número de columnas, densidad, tamaño de targets, márgenes, relación texto/aire.
4. **Muestrear color** con selector y agrupar en familias (crema, marrón, teal, pastel, acento); no adoptar un hex aislado sin revisar contraste claro/oscuro.
5. **Traducir a tokens ACUI** existentes o proponer nuevos con nombre semántico; nunca hardcodear en widgets.
6. **Validar** accesibilidad (contraste, foco, no depender solo del color), reduced motion y rendimiento.
7. **Documentar** el cambio en este archivo y cubrirlo con test/golden/demo cuando afecte componentes.

---

## 3. Ingeniería inversa del look & feel de ACNH

### 3.1 Qué hace que se vea “Animal Crossing”

1. **Superficie de papel/crema cálido** en lugar de blanco puro o gris frío; fondos con textura sutil o patrones de puntos.
2. **Tinta marrón cálida** en lugar de negro: jerarquía por tonos de brown (`#794F27`, `#725D42`, `#8A7B66`).
3. **Acento teal/mint vibrante** para selección/acción, con **foco amarillo soleado** (`#FFCC00`).
4. **Bordes de 2 px** y contornos tipo sticker; esquinas muy redondeadas (pills en inputs/botones, tarjetas ~20 px, modales ~22 px).
5. **Profundidad apilada “de juguete”**: el botón primario tiene una sombra sólida inferior de 5 px (`0 5px 0 0 #BDAEA0`); al presionar baja a 1 px. Los inputs tienen 2–4 px de sombra sólida (`#D4C9B4`). No hay glows ni gradientes glossy.
6. **Asimetría amable**: etiquetas/ribbons con ligera inclinación o recorte, globos de diálogo con cola/oreja, elementos tipo papel pegado; sin romper la legibilidad.
7. **Pasteles limitados**: 12 tonos de isla para cards/tags/badges; fondos tintados y puntos del mismo tono.
8. **Ilustración plana y redondeada**: iconos de trazo grueso con terminales redondeados, formas orgánicas, sin detalle realista.
9. **Ritmo de juguete**: animaciones cortas (150–350 ms), curvas suaves; rebotes solo en momentos lúdicos (rebote de toast, splash, transiciones “bounce/star”).
10. **Metáforas familiares**: NookPhone = smartphone (grid de apps, badges, status bar), inventario = cuadrícula de bolsillos, diálogo = caja inferior con nombre y texto que aparece letra a letra.

### 3.2 Patrones de layout observados → reglas ACUI

| Patrón de ACNH | Cómo se traduce en ACUI |
| --- | --- |
| **HUD periférico** (minimapa/reloj arriba-izquierda, herramientas/estado en esquinas) sin tapar la escena | `ACUIAppBar` compacta, overlays flotantes (`ACUIToast`, `ACUIBanner`), contenido central con aire; nada de chrome pesado. |
| **Menús a pantalla completa sobre fondo cálido** con jerarquía clara y foco en una acción | `ACUIScaffold` + `ACUISection`; una acción primaria por bloque; `ACUICard` como superficie. |
| **NookPhone**: marco tipo teléfono, status bar, grid 4 columnas de apps redondeadas, badge rojo de notificación | `ACUINookPhone` (grid configurable, badge, marco redondeado); badges e iconos como slots, no saturar. |
| **Inventario**: grid de slots, slot seleccionado con marco/realce, cantidad en badge, detalle lateral | `ACUIInventoryGrid` + `ACUITable`/`ACUICard` de detalle; patrón master-detail; soporte teclado/foco. |
| **Diálogo**: caja inferior, pestaña de nombre, texto con velocidad, indicador de continuar | `ACUIDialogBox` (typewriter, cursor, callback `onComplete`); respetar ritmo y accesibilidad (no bloquear lectores). |
| **Listas y ajustes**: filas con icono opcional, título/subtítulo, control a la derecha, separadores suaves | `ACUIListTile`, `ACUISwitch`, `ACUICheckbox`, `ACUIRadioListTile`, `ACUIExpansionPanel`; `ACUISection` para agrupar. |
| **Banners/notificaciones**: tarjetas con borde de color, icono en círculo tintado, sombra cálida | `ACUIBanner`, `ACUIToast`, `ACUISnackbar` con `ACUINoticeTone` (info/success/warning/error). |
| **Modales**: superficie crema con borde marrón, acciones apiladas/en fila, esquinas 22 px | `ACUIDialog`, `ACUIAlert`, `showACUIDialog`, `showACUIAlert`; scrim oscuro cálido. |
| **Transiciones**: slide/fade/scale suaves; transiciones juguetonas ocasionales | `ACUITabView`, `ACUIPageTransition` (slide, fade, scale, circular reveal, bounce, star spin, etc.). |
| **Progreso/recompensas**: barras redondeadas, hitos, estrellas, medallas | `ACUILinearProgress`, `ACUIProgressIndicator`, `ACUIProgressTracker`, `ACUIStarRating`, `ACUIAchievementBadge`. |

### 3.3 Paleta y tokens reales (fuente de verdad en código)

#### Tema referencia `island` (claro)

| Token | Hex | Uso |
| --- | --- | --- |
| `primary` | `#19C8B9` | Acción primaria, selección, acento |
| `primaryHover` / `primaryActive` | `#3DD4C6` / `#11A89B` | Estados de interacción |
| `background` | `#F8F8F0` | Fondo general crema |
| `backgroundContent` | `#F7F3DF` | Superficie de contenido/tarjetas |
| `backgroundSecondary` | `#F0E8D8` | Superficie alternativa |
| `backgroundInput` | `#FFFDF7` | Inputs |
| `textPrimary` | `#794F27` | Títulos, tinta principal |
| `textBody` | `#725D42` | Cuerpo |
| `textMuted` / `textSecondary` | `#8A7B66` / `#9F927D` | Texto de apoyo |
| `border` / `borderLight` | `#C4B89E` / `#E8E2D6` | Bordes 2 px / divisores |
| `focusYellow` | `#FFCC00` | Anillo de foco |
| `success` / `warning` / `error` | `#6FBA2C` / `#F5C31C` / `#E05A5A` | Estados |
| `tabActive` / `tabActiveText` | `#0CC0B5` / `#FFF9E3` | Tab activo |
| `sidebarActive` / `sidebarInk` | `#B7C6E5` / `#33415C` | Navegación lateral |

**Contraste medido (WCAG 2.1, aproximado):**

| Combinación | Ratio | Lectura |
| --- | --- | --- |
| `#794F27` sobre `#F8F8F0` | 6.65:1 | AA/AAA texto normal ✅ |
| `#725D42` sobre `#F7F3DF` | 5.61:1 | AA texto normal ✅ |
| `#8A7B66` sobre `#F7F3DF` | 3.69:1 | Solo texto grande / apoyo ⚠️ |
| `#9F927D` sobre `#F7F3DF` | 2.74:1 | Evitar en texto pequeño ⚠️ |
| `#FFFFFF` sobre `#19C8B9` | 2.10:1 | Insuficiente para texto pequeño; usar texto oscuro o teal más profundo en labels ⚠️ |
| `#794F27` sobre `#FFCC00` | 4.69:1 | AA para texto normal ✅ |
| `#F5EDDC` sobre `#322B20` (dark surface) | 12.0:1 | AAA ✅ |
| `#C9BBA3` sobre `#211C15` (dark bg) | 8.96:1 | AAA ✅ |

> Regla: en botones primarios teal, usar etiquetas **bold ≥ 14–16 px** o `onPrimaryColor` oscuro cuando el contraste blanco sea insuficiente. Revisar contraste en cada tema (`island` y presets).

#### Paleta de isla (12 tonos para Card/Tag/Badge/Chip)

`ACUIIslandColor` (`lib/src/theme/acui_palette.dart`):

| Tono | Solid | Pattern bg | Ink |
| --- | --- | --- | --- |
| `appPink` | `#F8A6B2` | `#FDE4E8` | `#A85565` |
| `purple` | `#B77DEE` | `#F0E8FF` | `#6A3A9A` |
| `appBlue` | `#889DF0` | `#E8EDFF` | `#4A5A8A` |
| `appYellow` | `#F7CD67` | `#FFF8E0` | `#7A6528` |
| `appOrange` | `#E59266` | `#FFF0E8` | `#8A4A2A` |
| `appTeal` | `#82D5BB` | `#E8FAF5` | `#2A6B5A` |
| `appGreen` | `#8AC68A` | `#E8F5E8` | `#3A6B3A` |
| `appRed` | `#FC736D` | `#FFE8E8` | `#9A3A3A` |
| `limeGreen` | `#D1DA49` | `#F5F8E0` | `#5A6B28` |
| `yellowGreen` | `#ECDF52` | `#FFFDE8` | `#6A5A28` |
| `brown` | `#9A835A` | `#F5F0E0` | `#5A4A2A` |
| `warmPeachPink` | `#E18C6F` | `#FFF0E8` | `#8A4A2A` |

Patrón de puntos: grid primario **28 px**, radio **1.4 px**, alpha **0.18** del solid; capa secundaria **14 px**, radio **1 px**, alpha **0.14** del solid mezclado con blanco al 55%.

#### Colores cromados de referencia (`ACUIReferenceColors`)

Incluyen `tabActive #0CC0B5`, `tabActiveText #FFF9E3`, `inputText #794F3F`, `selectMenuBackground #FFEEA0`, `switchOn #86D67A`, `dialogBorder #794F27`, `sidebarInk #33415C`, `titleGreen #27D039`, `tooltipBackground #F7F3DF`, `drawerShadow #3D3428`, etc. Cualquier componente nuevo debe reutilizarlos o añadir el token semántico en el lugar correcto, nunca un hex suelto.

#### Mapeo con paletas comunitarias de ACNH

- `#0cc6b8` (comunidad) → `ACUIColors.primary #19C8B9` / `tabActive #0CC0B5`.
- `#fff563` / `#f7cd67` (amarillo sol) → `appYellow`, `focusYellow`, `ACUIShadows` cálidos.
- `#f8f4c7` / `#fffffa` (cremas) → `background`, `backgroundContent`, `backgroundInput`.
- `#56ba5a`, `#9dffb0` (verdes) → `success`, `appGreen`, `limeGreen`.
- `#fdc0c7`, `#e18c6f` → `appPink`, `appOrange`, `warmPeachPink`.
- `#8b9df2`, `#81f1f7` → `appBlue`, `appTeal`, `skyBlue`.

### 3.4 Tipografía y escala

**Referencia ACNH:** logo Rat Fink Heavy; tagline Ministry; UI/diálogo Seurat; diálogo FOT-Rodin Wanpaku Pro EB (propietarias).

**Implementación ACUI:** Nunito empaquetada (Regular 400, Medium 500, SemiBold 600, Bold 700, Black 900) + fallbacks CJK (`Noto Sans SC`, `PingFang SC`, `Hiragino Sans GB`, `Microsoft YaHei`). Es redondeada, amigable y legible en tamaños pequeños.

| Estilo | Tamaño | Peso | Altura | Uso |
| --- | --- | --- | --- | --- |
| `displayLarge` / `displayMedium` / `displaySmall` | 48 / 40 / 32 | 900 | 1.2–1.25 | Títulos hero, números grandes |
| `headlineLarge` / `Medium` / `Small` | 28 / 24 / 20 | 700 | 1.3–1.35 | Títulos de pantalla/sección |
| `titleLarge` / `Medium` / `Small` | 18 / 16 / 14 | 700 | 1.4 | Títulos de card/fila |
| `bodyLarge` / `Medium` / `Small` | 16 / 14 / 12 | 500 | 1.5715 | Texto de lectura/UI |
| `labelLarge` / `Medium` / `Small` | 14 / 12 / 11 | 600 | 1.4 | Botones, tabs, badges |

Reglas: cuerpo mínimo 12–14 px; títulos 700/900 para el toque “juguete”; `letterSpacing` 0.01–0.02; evitar mayúsculas sostenidas salvo labels pequeños; `maxLines` + `ellipsis` en filas/tablas; soporte de text scaling sin romper layouts.

### 3.5 Espaciado, radios, bordes y sombras

**Espaciado (`ACUISpacing`)**: base 8 px. Escala legacy `xxs 4`, `xs 8`, `sm 12`, `md 16`, `lg 24`, `xl 32`, `xxl 48`, `xxxl 64`. Escala referencia: `refXS 4`, `refSM 8`, `refMD 12`, `refLG 16`, `refXL 24`. Regla: 4/8 dentro de componentes, 12–16 en filas, 24–32 entre secciones, 32–48 en páginas.

**Radios (`ACUIBorderRadius`)**: botones/inputs/tags/chips tipo pill (`50`/`full 9999`), small 16, large 24; cards 20; tooltips 16; modales 22; drawers 20; notificaciones/expansion panels 18; tablas 20; dropdown trigger 12 y menú 28; base tokens `referenceSm 12`, `referenceBase 18`, `referenceLg 24`. **Nunca 0** salvo requisito técnico.

**Bordes**: 2 px es la firma; color según tema (`borderLightColor` o `borderColor`), foco amarillo (`#FFCC00`). Evitar bordes de 1 px genéricos salvo divisores hairline.

**Sombras (`ACUIShadows`)**: siempre cálidas (`rgba(61,52,40,…)`), nunca negro frío salvo modal `xl`:
- `sm`: `0 2px 4px rgba(61,52,40,.06)`
- `md`: `0 3px 10px rgba(61,52,40,.10)`
- `lg`: `0 8px 24px rgba(61,52,40,.14)`
- `xl` modal: `0 18px 50px -12px rgba(0,0,0,.25)`
- Botón isla: `0 5px 0 0 #BDAEA0` (hover `0 6px`, pressed `0 1px`)
- Input: `0 3px 0 0 #D4C9B4` (small 2, large 4)
- `tabActive`: `0 3px 0 0 rgba(61,52,40,.08)`

### 3.6 Movimiento y sonido (sensación)

Tokens en `ACUIAnimations` (`lib/src/theme/acui_motion.dart`):

| Token | Valor | Uso típico |
| --- | --- | --- |
| `fast` | 150 ms | Hover/focus, cambios de estado |
| `normal` | 250 ms | Botones, chips, tabs, hovers |
| `slow` | 350 ms | Cards, drawer, transiciones lentas |
| `panel` | 300 ms | Expansion panels, zoom-in modal |
| `progress` | 600 ms | Llenado de progreso, splash de checkbox |
| `verySlow` | 500 ms | Énfasis puntual |

Curvas: `standard = cubic-bezier(0.4, 0, 0.2, 1)`, `drawer = cubic-bezier(0.2, 0, 0.2, 1)`, `bounceIn = easeOutBack`, `bounceOut = easeInBack`. Reglas:

- Feedback de press/hover inmediato; transiciones de contenido suaves, nunca bloqueantes.
- Rebotes/overshoot solo en interacciones lúdicas (toasts, loaders, transiciones “bounce/star”); no en formularios/tablas.
- Respetar `MediaQuery.disableAnimations`: los componentes nuevos deben reducir/eliminar animaciones no esenciales.
- En ACNH el sonido es parte del delight (clicks, chimes, “animalese”); en ACUI el core no depende de plugins de audio, pero los componentes emiten **eventos semánticos** (`ACUISound`: `tap`, `select`, `toggle`, `open`, `close`, `success`, `warning`, `error`, `reward`, `bell`, `hover`) a través de `ACUISoundScope` / `ACUIApp.sounds`. Sin scope todo es no-op. El paquete compañero `packages/animal_crossing_ui_sounds` aporta un pack original sintetizado y un player sobre `audioplayers`; ver `doc/sound.md`.

### 3.7 Anatomía de componentes clave

| Componente | Anatomía / medidas | Estados y reglas |
| --- | --- | --- |
| `ACUIButton` | Pill (radio 50/full), padding según tamaño, sombra apilada 5 px, texto label semibold/bold; primario teal, secundario crema con borde, texto sin fondo; `danger`, `ghost`, `loading`, `disabled`, `fullWidth`, `icon` opcional. | Hover sube sombra, pressed baja 1 px, focus ring amarillo 2–3 px, disabled desaturado, loading spinner sin perder ancho. |
| `ACUITextField` | Pill (radio 50), fondo `#FFFDF7`, borde 2 px + sombra inferior 3 px, placeholder muted, `allowClear`, `status` (none/error/warning), multiline. | Foco con anillo amarillo; error/warning cambia borde/sombra; clear con botón ≥ 44 px. |
| `ACUICard` | Superficie `contentColor` (`#F7F3DF`), radio 20, borde 2 px, padding 24×16; variantes `standard`, `dashed`, `pattern`; `hoverable`/`onTap` con lift -2 px y cursor. | Hover solo si es interactivo; patrón de puntos para énfasis; no anidar sombras fuertes. |
| `ACUISection` | Título 20 bold + descripción 14 muted + contenido, separación vertical 16. | Usar para agrupar demos y pantallas; no repetir títulos dentro. |
| `ACUIListTile` | Fila con padding 16×12, radio 12, título `titleMedium` 600, subtítulo `bodySmall`, leading/trailing opcionales, selección azul (`sidebarActive`), hover crema. | Toda la fila tocable si `onTap`; `selected` + semántica; `enabled: false` desaturado. |
| `ACUIAppBar` | Altura 56, borde inferior 2 px, título 20 w700, leading/actions; fondo configurable (surface en shell desktop, color en móvil). | Contraste automático según luminancia; no duplicar app bars. |
| `ACUIDrawer` | Ancho 280 por defecto, header opcional, secciones con títulos, items con selected, footer; radio derecho 20, borde 2 px. | Persistente en desktop (≥1024) o vía `showACUIDrawer`; scrim/barrera dismissible; foco atrapado y cierre con Escape/toque scrim. |
| `ACUITabBar` | Contenedor crema redondeado + fila de tabs pill; activo `tabActive #0CC0B5` con texto `#FFF9E3`. | `ACUITabView` sincronizado; iconos opcionales; en pantallas angostas limitar nº de tabs o usar scroll/drawer. |
| `ACUIBanner`/`ACUIToast` | Tarjeta con tono semántico (success/warning/error/info), icono en círculo tintado, borde 2 px y sombra cálida. | Dismiss opcional; toast posiciones top/center/bottom y duración configurable; no abusar de toasts. |
| `ACUIDialog`/`Alert` | Modal centrado, radio 22, borde marrón 2 px, título, contenido, acciones; scrim oscuro. | Acción primaria clara; cierre por scrim/escape; foco inicial en acción segura. |
| `ACUIExpansionPanel` | Fila título/subtítulo + caret circular teal rotatorio, borde 2 px, radio 18, animación 300 ms. | Un panel abierto a la vez si es acordeón; contenido con padding consistente. |
| `ACUIInventoryGrid` | Grid de slots 48×48 con separación 8 px, slot vacío crema, item fondo tintado, selección con borde teal 2 px, badge de cantidad. | Columnas configurables; en móvil reducir columnas (p. ej. 5) para evitar overflow. |
| `ACUINookPhone` | Marco redondeado con borde grueso, status bar, grid de apps (4 columnas), iconos en slots, badge. | Metáfora familiar; no abusar de iconos; respetar tamaños táctiles. |
| `ACUIDataTable`/`ACUITable` | Cabecera, filas alternas, hover `#ECE4CC`, bordes/divisores cálidos, toolbar con búsqueda/paginación/selección. | En pantallas pequeñas permitir scroll horizontal o columnas flexibles; estados vacíos y de carga. |

### 3.8 Catálogo de layouts ACNH → `ACUIScaffold` / patrones

| Necesidad | Patrón nativo | Reglas de acomodo |
| --- | --- | --- |
| Pantalla simple/artículo | `ACUIScaffoldType.simple` o `DemoScroll` | Ancho máximo ~1120 px, padding lateral 16 (móvil) / 32 (desktop). |
| Navegación lateral | `withDrawer` / `ACUIDrawer` persistente en desktop | Sidebar 256–280 px; en móvil drawer overlay con botón “Menú”; nunca dos navegaciones compitiendo. |
| Dashboard/overview | `dashboard` o `ResponsiveGrid` | 1 columna < 600, 2–3 tablet, 3–4 desktop; cards de altura uniforme o `Wrap` alineado arriba. |
| Formulario | `form` / `ACUILayouts.form` | Ancho máximo 500–680 px; campos apilados; acciones agrupadas en `Wrap`; labels claros. |
| Lista/inventario | `list` / `ACUILayouts.sectionedList` | Filas nativas `ACUIListTile`, secciones con título; soporte teclado y foco. |
| Split master-detail | `split` | Sidebar 280–320 px en desktop; en móvil pasar a navegación/detalle apilado. |
| Galería | `gallery` / `ResponsiveGrid` | Aspect ratio cuadrado, columnas adaptativas, lazy si hay muchos ítems. |
| Chat | `chat` | Burbujas alineadas, ancho máx. ~70–80%, input fijo inferior; timestamps discretos. |
| Feed | `feed` | Cards apiladas, ancho de lectura ~640–760 px centrado, load more/refresh. |
| Settings | `settings` | Agrupado por secciones, switches/chevrons a la derecha, destructive separado al final. |
| Estado vacío | `ACUIEmptyState` (`ACUILayouts.centered`) | Ilustración/icono opcional, título, mensaje breve y UNA acción primaria. |

### 3.9 Responsive y acomodo (breakpoints ACUI)

`ACUIResponsive`: móvil `< 600`, tablet `600–1199`, desktop `≥ 1200`. La navegación de la demo cambia a sidebar en `≥ 1024`.

Principios de acomodo:

- **Mobile-first real**: probar 390×844 y 360×640; ningún overflow horizontal/vertical. Usar `Wrap`, `Flexible`, `Expanded`, `FittedBox`, `LayoutBuilder` y grids con columnas calculadas por ancho real.
- **Desktop con aire**: centrar contenido con ancho máximo (`DemoScroll`, 1120–1200 px), no estirar formularios/tablas innecesariamente; aprovechar 2–4 columnas en grids y sidebars.
- **Jerarquía de scroll**: una sola dirección de scroll principal por pantalla; evitar scrolls anidados verticales.
- **Densidad**: filas/tablas compactas pero con target táctil ≥ 44×44; padding de card 24×16; separación entre secciones 24–32.
- **Nada de `Expanded` dentro de scroll vertical sin altura acotada**; usar `shrinkWrap` o `LayoutBuilder`/slivers cuando corresponda.

### 3.10 Voz, tono y microcopy

- Cercano, optimista, tranquilo; frases cortas en inglés o español según idioma de la app. Evitar tecnicismos fríos y signos de exclamación excesivos.
- Acciones con verbos claros (“Guardar”, “Crear isla”, “Invitar vecino”); estados vacíos que invitan en vez de culpar.
- Nada de emojis decorativos ni iconos de relleno en la demo; el texto y la jerarquía deben sostenerse solos.

### 3.11 Arte, iconografía y texturas (reglas de producción)

- **Iconos**: SVG lineales, trazo ~2 px, terminales redondeados, geometría simple, color del tema; sin degradados ni sombras internas. Los assets actuales viven en `lib/src/assets/icons/` y deben ser originales o con licencia compatible.
- **Ilustraciones**: vector plano, formas orgánicas, paleta de isla; **no** calcar ni vectorizar personajes/iconos de Nintendo.
- **Patrones**: puntos, líneas onduladas, papel/crema; se implementan con `CustomPainter` (p. ej. `ACUIDotsPainter`, `ACUIDashedBorderPainter`) para nitidez y rendimiento, no con bitmaps pesados.
- **Texturas**: grano de papel sutil solo si es barato (painters/overlays), sin afectar contraste del texto.
- **Emojis**: prohibidos como parte del chrome/demo; si un componente de juego necesita representar un emoji (reaction wheel, NookPhone), es preferible aceptar un `Widget`/icono propio o documentar la limitación antes que agregar ruido.

---

## 4. Accesibilidad y protección de la experiencia

- **Foco visible**: anillo amarillo `#FFCC00` de 2–3 px en botones, inputs, tiles y controles; navegación completa por teclado en desktop (Tab/Shift+Tab, Enter/Space, Escape para cerrar overlays).
- **Semántica**: labels en icon-only buttons, `Semantics(button/label/checked/selected)`, roles correctos; no depender solo de color para error/selección.
- **Contraste**: ver tabla de ratios; para texto pequeño usar brown oscuro/crema, no blanco sobre teal claro; revisar presets de personajes/temporadas (algunos usan colores vivos).
- **Targets**: ≥ 44×44 lógicos (48×48 recomendado) en botones, slots, tabs, iconos y cierres.
- **Movimiento**: animaciones ≤ ~350 ms en interacción; respetar `disableAnimations`; evitar parpadeos; no auto-avanzar contenido esencial.
- **Text scaling**: probar `textScaleFactor` 1.3–2.0; usar `maxLines`/ellipsis y layouts flexibles; evitar alturas fijas donde entre texto.
- **Internacionalización**: Nunito + fallbacks CJK; evitar texto dentro de imágenes; permitir RTL/crecimiento.
- **Seguridad de UI**: nunca ejecutar código desde datos; validar entradas con `ACUIValidators`; no exponer tokens en logs/errores; overlays deben poder cerrarse sin dejar estado bloqueado.

---

## 5. Guía de la demo (vitrina)

La demo (`example/`) debe sentirse como un **sistema de diseño navegable**, no como un collage:

- **Sin ruido**: sin emojis ni iconos decorativos en títulos, listas, botones o datos. Los componentes que internamente usan glifos se muestran con criterio.
- **Componentes nativos**: usar `ACUISection` para agrupar, `ACUIDrawer`/`showACUIDrawer` para navegación, `ACUICard(onTap:, hoverable:)`, `ACUIListTile`, `ACUITextField(status:, allowClear:)`, `ACUIChip`, `ACUITabBar`, `ACUILayouts.*`; no reinventar con `GestureDetector`/`Container` cuando exista componente ACUI.
- **Shell**: `HomePage` usa sidebar persistente `ACUIDrawer` en desktop (≥1024) y `showACUIDrawer` en móvil/tablet; `ACUIAppBar` única; sin navegación inferior gigante.
- **Páginas**: `DemoScroll` (máx. ~1120 px, padding adaptativo), `DemoPageHeader`, `ResponsiveGrid`; formularios máx. ~680 px; sin dobles app bars; grids con columnas calculadas por `LayoutBuilder`.
- **Estados**: cada componente se demuestra con sus props reales (variantes, tamaños, loading, disabled, error, dark theme) sin datos falsos innecesarios.
- **Calidad visual**: sin overflows en 390×844 y 1440×900; animaciones de la demo no deben impedir tests (evitar `pumpAndSettle` con spinners infinitos; usar pumps acotados).
- **Themes**: permitir cambiar tema y ver la UI en claro/oscuro sin perder contraste ni legibilidad.

---

## 6. Checklist de auditoría de fidelidad

Antes de cerrar un cambio de diseño/componente:

- [ ] ¿Parece de la misma “isla”? Superficie crema, tinta marrón, acento teal/mint, foco amarillo, radios generosos, borde 2 px, sombra cálida.
- [ ] ¿Usa tokens (`theme.*`, `ACUISpacing`, `ACUIBorderRadius`, `ACUIShadows`, `ACUIAnimations`, `ACUITextStyles`) sin hex/duraciones mágicas?
- [ ] ¿Respeta la escala de espaciado y el ritmo de secciones (24–32)?
- [ ] ¿Estados default/hover/pressed/focus/disabled/loading/error están definidos y son distintos?
- [ ] ¿Animaciones ≤ 350 ms en interacción, curva estándar/drawer, sin rebote donde no toca?
- [ ] ¿Accesibilidad: contraste AA, foco visible, semántica, targets ≥ 44 px, teclado, reduced motion?
- [ ] ¿Responsive: 360/390, tablet 600–900, desktop 1024/1440; sin overflows; contenido centrado con ancho máximo?
- [ ] ¿Narrativa: una acción primaria por bloque, microcopy cálido y claro, estado vacío útil?
- [ ] ¿Sin assets/fuentes/arte propietario; iconos y patrones originales o licenciados?
- [ ] ¿Sin ruido decorativo (emojis/iconos de relleno) en demo y chrome?
- [ ] ¿Tests/goldens/demo actualizados y `bash tool/check.sh` verde?

---

## 7. Brechas conocidas y próximos pasos de fidelidad

1. **Fuentes propietarias**: no se distribuyen Rat Fink Heavy/Ministry/Seurat/Rodin; Nunito es el sustituto oficial. Si se necesita más carácter de marca, evaluar una fuente display open-source con licencia OFL y documentar fallback.
2. **Emojis internos en componentes de juego**: `ACUIAchievementBadge`, `ACUISeasonalBanner`, `ACUICatalogCard`, `ACUIFossilDisplay`, `ACUIMessageBottle`, `ACUINookPhone` y `ACUIReactionWheel` aún renderizan glifos/emojis internos. Plan: migrarlos a slots `Widget? icon/artwork` con fallback sobrio, sin romper API.
3. **Contraste en botones primarios**: blanco sobre `#19C8B9` (2.1:1) no cumple texto normal; ajustar `onPrimaryColor`/tono o exigir bold grande. Auditar todos los presets.
4. **Reduced motion**: no todos los componentes consultan `disableAnimations`; agregar guardas en loaders, transiciones y animaciones decorativas.
5. **Sonido**: hooks implementados (`ACUISoundScope`, `ACUISoundPlayer`, `ACUISounds`) y pack original opcional en `packages/animal_crossing_ui_sounds` (`audioplayers`); el core sigue sin dependencias de audio. Ampliar el pack con variantes estacionales si se desea (`doc/sound.md`).
6. **Texturas/patrones**: ampliar painters originales (papel, líneas onduladas, patrones de temporada) con tests de rendimiento.
7. **Golden/visual audit**: `test/_visual_audit_test.dart` depende de `/tmp/opencode/shots` y tiene overflows/desajustes heredados; convertir una parte a goldens versionados en `test/goldens/` con tamaños y fuentes consistentes para CI.
8. **Documentación viva**: cada nueva referencia o decisión de fidelidad debe añadirse a las tablas de este archivo y reflejarse en tokens/tests.

---

## 8. Propiedad intelectual y ética

- *Animal Crossing* y *Animal Crossing: New Horizons* son marcas y obras de Nintendo. Este proyecto es un **homenaje no oficial** sin afiliación ni respaldo.
- Las referencias enlazadas (capturas, videos, artículos, paletas comunitarias) se usan para **estudio y análisis**. No se copian imágenes, sprites, modelos, sonidos, tipografías propietarias ni código sin licencia.
- Respetar los términos de los sitios de referencia (p. ej. Game UI Database prohíbe usar su contenido para generación de assets/ML): no descargar sus imágenes al repo ni entrenar/generar assets con ellas.
- Cualquier asset nuevo debe ser original, generado por el equipo con herramientas propias, o tener licencia compatible y atribución.
