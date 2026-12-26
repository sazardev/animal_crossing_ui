# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.9.0] - 2026-12-20

### Added
- **Cozy sound feedback hooks:** `ACUISound` semantic events (`hover`, `tap`, `select`, `toggle`, `open`, `close`, `success`, `warning`, `error`, `reward`, `bell`), `ACUISoundPlayer` / `ACUISilentSoundPlayer`, `ACUISoundConfig`, `ACUISoundScope` and `ACUISounds` helpers. `ACUIApp(sounds: ...)` wires the scope; without configuration every component stays silent.
- **Semantic triggers across components:** buttons, modal buttons, tags/chips, cards, list tiles, checkbox/switch/radio, tabs, sliders, star ratings, text field clear, expansion panels, dialog box, bell/fruit/achievement/catalog/villager/inventory/reaction/message-bottle widgets, dialogs, alerts, pickers, snackbars, toasts, banners, drawers, menus and navigation bars emit sounds on real activation. Hover feedback is opt-in (`playOnHover`) and repeated triggers are throttled (60 ms).
- **`animal_crossing_ui_sounds` companion package:** `ACUIAudioPlayersSoundPlayer` backed by `audioplayers` with a 3-voice pool, `preload()` and `dispose()`, plus `ACUISoundPack.island()` with 11 original synthesized WAV sounds (~350 KB) and the reproducible generator `tool/generate_sounds.dart`. The core package keeps zero audio dependencies.
- **Demo & docs:** the example app plays sounds and adds a `Sound: on/off` app bar toggle; added `doc/sound.md`, updated README, component catalog, `DESIGN.md`, `ARCHITECTURE.md`, `STACK.md`, agent guides and landing page copy.
- **Tests & tooling:** root widget tests for scope/throttle/errors/component triggers, companion package WAV/pack tests, and gate scripts extended to format, analyze, test and budget the new package.

### Changed
- Bumped version references to `0.9.0`.

## [0.8.2] - 2026-12-20

### Added
- Expanded the Widgetbook catalog from 58 components / 76 stories to **74 components / 146 use cases**, covering every documented component plus `ACUIApp`, `ACUIThemePresets` and a new **Foundations & Primitives** category.
- Added dedicated stories for `ACUIRadioListTile`, `ACUIListViewBuilder`, `ACUIGridViewBuilder`, `ACUISkeletonText`, `ACUITabView`, `ACUIVerticalDivider`, `ACUIDrawerHeader`, `ACUINavigationDrawerItem`, `ACUIHoverBuilder`, `ACUIIcon`, `ACUIBlobClipper`, `ACUIModalSurface`, `ACUIModalButton` and `ACUIDialogCloseButton`.
- Theme add-on now exposes all 15 ACUI presets in light and dark variants (30 themes), plus palette/theme playgrounds showing every `ACUIIslandColor` and semantic token.
- Story coverage for all 10 `ACUIScaffold` layouts, modal launchers (`showACUIAlert`, `showACUIDialog`, `showACUIDrawer`, `showACUIMenu`, etc.), all loading styles, achievement tiers, seasons, fruit types, progress edge cases, data-table states and shared primitive interactions.
- Storybook interaction tests for alert/dialog modals, drawer overlay, toast controller and all scaffold layouts, plus a catalog test asserting all 74 component names are registered.

### Changed
- Reworked and split storybook story files into focused modules (<800 lines each) with consistent Playground/States/Gallery conventions, responsive previews and callback readouts.
- Updated README, component catalog, architecture, storybook docs and website copy counts to 72 documented components / 146 stories.
- Bumped version references to `0.8.2`.

### Fixed
- `ACUIScaffold(type: ACUIScaffoldType.withDrawer)` now scrolls tall content on short/mobile viewports instead of overflowing, with a regression test in `test/refactored_components_test.dart`.

## [0.8.1] - 2026-12-19

### Fixed
- Resolved the three `avoid_types_on_closure_parameters` analyzer infos in `ACUIApp` and `ACUIBellCounter` so pub.dev static analysis scores 50/50 (160/160 pub points).
- Removed an unresolved `[Nunito]` dartdoc reference in `ACUITextStyles`.

### Changed
- Updated root development lint tooling resolution (`very_good_analysis` 10.3.0, `lints` 6.1.0) and bumped version references to `0.8.1`.

## [0.8.0] - 2026-12-19

### Added
- Showcase website at [animal-crossing-ui.sazardev.stream](https://animal-crossing-ui.sazardev.stream) with real app screenshots, interactive theme playground, live Flutter example app (`/demo/`) and Widgetbook (`/storybook/`), built with flat Animal Crossing styling and zero CSS gradients.
- AI-agent onboarding: `dart run animal_crossing_ui:setup_agent` command (targets `auto`, `opencode`, `claude`, `cursor`, `codex`, `all`) that installs the `animal-crossing-ui` skill, `acui-designer` subagent, `/acui-screen` command and `AGENTS.md` guidance into any Flutter project.
- Agent-ready documentation: `/llms.txt`, `/llms-full.txt`, `/agents.md`, hosted skill, `robots.txt` AI crawler policy, rich structured data/FAQ and GitHub component catalog under `doc/components/`.
- pub.dev showcase metadata: stronger description/topics, homepage pointing to the website and four real screenshots.

### Changed
- Repositioned README and package metadata around the cozy, Material-free design-system value proposition, live demos and AI-agent setup.
- Updated all component docs, scripts and website references to the new `doc/components/` layout.
- Bumped package and website version references to `0.8.0`.

## [0.7.0] - 2026-12-19

### Added
- Widgetbook `3.25.0` storybook app in `storybook/` with 58 components and 76 use cases across Actions & Inputs, Display, Feedback & Overlays, Navigation & Pickers, and Game · Island.
- Storybook addons: ACUI theme presets, viewport presets, text scaling, zoom, and widget inspector, plus live knobs in playground, states, and gallery stories.
- Storybook test coverage for desktop (`1440×900`) and mobile (`390×844`) viewports, custom home page, Linux/web scaffolding, and release web build support.
- Tooling and CI integration for the storybook: formatting, analyzer, tests, file budgets, and dependency setup.

### Changed
- Updated contributor, architecture, stack, and README documentation with storybook setup, commands, structure, and release workflow details.

### Fixed
- `ACUIDialog` actions now wrap onto multiple lines on narrow screens without stretching their buttons.
- `ACUIDataTable` pagination now wraps into two groups on narrow widths instead of overflowing.

## [0.6.0] - 2026-12-19

### Added
- Reference design system: semantic tokens in `ACUIReferenceColors`, derived theme tokens in `ACUIThemeData`, bundled Nunito typography, self-contained SVG icons, and palette/motion helpers.
- New primitives: `ACUISkeleton`, `ACUITag`, `ACUITitle`, modal building blocks (`ACUIModalRoute`, `ACUIModalButton`, `ACUIModalSurface`), animated wrappers, hover builder, and notice helpers.
- Accessibility and visual coverage: semantics/keyboard tests, game component tests, theme token tests, and a manual visual audit gallery.
- Maintainer docs and tooling: `DESIGN.md`, `ARCHITECTURE.md`, `STACK.md`, `CONTRIBUTING.md`, `SECURITY.md`, `CODE_OF_CONDUCT.md`, `AGENTS.md`, versioned git hooks, security scan, file budget checks, and CI workflow.

### Changed
- Reworked 60+ widgets (buttons, inputs, selection controls, dropdowns, tabs, tables, pickers, dialogs, navigation, progress, and game components) to match the reference visual language.
- Theme presets now derive component tokens from their palette in both light and dark modes.
- Expanded accessibility with semantics, visible focus, keyboard navigation, contrast-aware foregrounds, and reduced-motion support.
- Refreshed the example app across component catalogs, forms, navigation, tables, themes, and layouts, with Linux and web support.

### Fixed
- Corrected switch thumb geometry, tooltip overlay layout, dropdown keyboard navigation, button custom colors and loading states, text field states, picker panels, and dialog contrast.
- Replaced decorative emoji and glyphs in game widgets with drawn motifs and text.

## [0.4.0] - 2025-11-23

### Added

#### Comprehensive Documentation
- Complete API documentation for all 60+ components
- Detailed usage examples and common patterns for every widget
- Developer tips including performance, accessibility, and best practices
- Real-world code samples demonstrating composition and integration
- Platform-specific notes and considerations

#### New Core Components
- **ACUIAlert**: Confirmation dialogs with async result handling
- **ACUIToast**: Colored notifications with global controller (success/error/warning/info types)
- **ACUISearchBar**: Search input with controller, clear button, and submit handling
- **ACUIMenu**: Popup context menus with positioning and generic return types
- **ACUISnackbar**: Bottom notifications with actions and auto-dismiss
- **ACUIDatePicker**: Calendar date selection with range constraints
- **ACUITimePicker**: Time selection with 12/24 hour format support
- **ACUINavigationDrawer**: Alternative side navigation with header/footer support

#### Layout & Display Components
- **ACUIListView** + **ACUIListViewBuilder**: Scrollable lists with automatic spacing
- **ACUIGridView** + **ACUIGridViewBuilder**: Responsive grid layouts with builder pattern
- **ACUITabBar** + **ACUITabView**: Segmented control tabs with state preservation
- **ACUIBanner**: Notification banners with semantic colors (info/warning/success/error)
- **ACUIEmptyState**: No content placeholders with icon, message, and action button
- **ACUILinearProgress**: Horizontal progress bars (determinate/indeterminate)
- **ACUIProgressIndicator**: Circular progress spinners with CustomPaint
- **ACUIIcon**: Icon rendering without Material dependencies

#### Enhanced Components
- **ACUILoadingSpinner**: Six animation styles (spinner, dots, typing, fallingLetters, leaf, bells)
- **ACUIBellCounter**: Currency display with count-up animation
- **ACUIStarRating**: Interactive ratings with half-star support
- **ACUIDialogBox**: Character dialogs with typing animation and speed control

#### Animal Crossing Game Components Collection (15 specialized widgets)
- **ACUIInventoryGrid**: Pocket-style item management
- **ACUICatalogCard**: Item browsing with price and ownership status
- **ACUIReactionWheel**: Circular emoji picker
- **ACUIWeatherWidget**: Weather condition display
- **ACUIFossilDisplay**: Museum collection tracker
- **ACUIFruitCounter**: Harvest counting with CustomPaint fruit icons
- **ACUIMessageBottle**: Expandable collectible messages
- **ACUISeasonalBanner**: Event and season announcements
- **ACUINookPhone**: App launcher grid interface
- **ACUIVillagerCard**: Character profile cards with personality types
- **ACUIAchievementBadge**: Reward badges with tier levels
- **ACUIProgressTracker**: Collection progress with percentage display

### Improved

#### Theme System
- All 16+ predefined themes now include comprehensive documentation
- Character themes: Isabelle, Tom Nook, K.K., Celeste, Timmy, Kicks, Blathers, Sable
- Seasonal themes: Spring, Summer, Autumn, Winter
- Special themes: Nook Miles, Nook Shopping, Classic, Pastel Dream
- Full light/dark mode support across all themes
- Custom theme builder with complete color specification

#### Developer Experience
- ACUIResponsive utility with mobile/tablet/desktop breakpoints
- ACUIValidators for email, password, phone, and URL validation
- ACUILayouts presets for forms, grids, and card lists
- ACUIPageTransition with 8 animation types
- ACUIShadows for optional depth effects
- ACUIAnimations helper utilities

### Documentation
- Professional README with no emojis
- Complete component reference with categorization
- Installation and quick start guide
- Best practices and usage patterns
- Migration guides between versions
- Comprehensive example app showcasing all features

### Fixed
- Improved text rendering across all components
- Enhanced animation performance in loading spinners
- Better state management in interactive components
- Consistent spacing and padding throughout library

## [0.3.0] - 2025-11-15

### Added
- ACUIRadio and ACUIRadioListTile for single-choice selections
- ACUIDropdown for selection menus
- ACUISection for labeled content organization
- ACUIContainer as lightweight styled wrapper
- ACUIExpansionPanel for collapsible sections
- ACUIDivider and ACUIVerticalDivider for visual separation

### Changed
- Updated ACUILoadingSpinner with multiple animation styles
- Enhanced dialog APIs with showACUI* helper functions

## [0.2.0] - 2025-11-01

### Added
- ACUICheckbox with animation support
- ACUISwitch with slide transitions
- ACUISlider for continuous value selection
- ACUIChip for tags and filters
- ACUIBadge for notifications
- ACUIAvatar for profile pictures
- ACUIListTile for structured list items
- ACUITooltip for hover information

### Improved
- Better theme color consistency
- Enhanced responsive breakpoints
- Optimized widget performance

## [0.1.0] - 2025-10-15

### Initial Release
- Core components: ACUIApp, ACUIButton, ACUICard, ACUITextField
- Navigation: ACUIScaffold, ACUIAppBar, ACUIDrawer, ACUIBottomNavigationBar
- Dialogs: ACUIDialog with showACUIDialog helper
- Theme system with 16+ predefined themes
- Light/dark mode support
- Responsive utilities
- Flutter 3.0+ compatibility
- Zero Material/Cupertino dependencies

[0.4.0]: https://github.com/sazardev/animal_crossing_ui/releases/tag/v0.4.0
[0.3.0]: https://github.com/sazardev/animal_crossing_ui/releases/tag/v0.3.0
[0.2.0]: https://github.com/sazardev/animal_crossing_ui/releases/tag/v0.2.0
[0.1.0]: https://github.com/sazardev/animal_crossing_ui/releases/tag/v0.1.0
  - Theme-aware colors

#### Inventory & Items 🎒
- **ACUIInventoryGrid**: Pocket/storage grid system
  - 40+ customizable slots
  - Quantity badges on items
  - Selection highlighting
  - Tap and long-press support
- **ACUICatalogCard** 📖: Browse catalog items
  - Item image display
  - Price in bells
  - "Owned" status badge
  - Category labels
- **ACUIFossilDisplay** 🦴: Museum fossil tracker
  - Donation status indicator
  - Custom icon support
  - Compact grid-friendly design

#### Social & Reactions 😊
- **ACUIReactionWheel**: Circular reaction picker
  - 8 reaction slots
  - Smooth hover animations
  - Center label display
  - Customizable reactions
- **ACUIVillagerCard** 🏘️: Neighbor profiles
  - Personality types with colors
  - Species display
  - Catchphrase bubbles
  - Favorite star marking

#### Environment & Nature 🌸
- **ACUIWeatherWidget** ☀️: Island weather display
  - 5 weather conditions (sunny, cloudy, rainy, snowy, clear)
  - Temperature display
  - Location label
  - Gradient backgrounds
- **ACUIFruitCounter** 🍎: Harvest tracker
  - 5 fruit types (apple, orange, pear, peach, cherry)
  - Custom painted fruit icons
  - Increment/decrement buttons
  - Color-coded by fruit
- **ACUISeasonalBanner** 🌸: Seasonal events
  - 4 seasons with gradients
  - Seasonal emojis
  - Custom messages
  - Full-width design

#### Communication & Items 📱
- **ACUIMessageBottle** 📜: Wash ashore messages
  - Tap-to-open animation
  - Message reveal with scroll
  - Author attribution
  - Scale animation on press
- **ACUINookPhone** 📱: Island phone interface
  - App grid layout
  - Badge notifications
  - Custom app icons
  - Status bar simulation

#### Achievements 🏆
- **ACUIAchievementBadge**: Nook Miles achievements
  - 4 tiers (bronze, silver, gold, platinum)
  - Progress tracking
  - Reward display
  - Unlock animations

### Documentation & Examples
- **Complete Interactive Demo**: All 15 components showcased in "AC Game 🎮" page
- **Updated AC_COMPONENTS_GUIDE.md**: Full usage guide for all components
- **Zero Compile Errors**: All components production-ready
- **Theme Integration**: Every component respects theme colors

## [0.4.0] - 2024-11-23

### Added - MAJOR: 9 New Essential Components 🎯
- **ACUIRadio** & **ACUIRadioListTile**: Radio button for single selection with list tile variant
  - Generic type support for type-safe values
  - Circular flat design, no borders
  - Perfect for forms and settings
- **ACUIDropdown** & **ACUIDropdownItem**: Dropdown selector with overlay menu
  - Generic type support for flexible data
  - Smooth open/close animations
  - Positioned overlay menu system
- **ACUISearchBar**: Search input with clear button
  - Auto-show/hide clear button when text present
  - Full rounded pill shape
  - Text change and submit callbacks
- **ACUILoadingSpinner**: Circular loading spinner
  - Smooth rotation animation
  - Customizable size and color
  - Flat rounded stroke design
- **ACUIEmptyState**: Empty state with optional illustration
  - Optional title, icon, and action button
  - Center-aligned friendly design
  - Perfect for empty lists or no-data states
- **ACUIBanner**: Informational banner with context types
  - Four types: info, warning, success, error
  - Optional leading icon and dismiss button
  - Flat background with appropriate colors
- **ACUIContainer**: Flexible container widget
  - Customizable padding, margin, size
  - Optional color and border radius
  - Clean wrapper for content
- **ACUISection**: Section with title and content
  - Optional description and action widget
  - Perfect for organizing UI into labeled sections
  - Clean spacing and typography
- **ACUIExpansionPanel**: Expandable/collapsible panel
  - Smooth expand/collapse animation
  - Optional subtitle
  - Rotation animation for expand icon

### Added - Powerful Utilities & Helpers 🛠️
- **ACUIResponsive**: Responsive design helper
  - Screen size breakpoints (mobile, tablet, desktop)
  - Device type detection
  - Responsive value picker
  - Responsive padding and sizing
- **ACUIValidators**: Form validation utilities
  - Email, phone, URL validators
  - Password strength checker (0-4 scale)
  - Length, number, and required field validators
  - Built-in error messages with friendly tone
- **ACUILayouts**: Common layout presets
  - Form layout with consistent spacing
  - Card grid for catalogs and inventories
  - Sectioned list for settings-style pages
  - Centered content layout
  - Scrollable content with spacing
  - Hero header for profile pages
- **ACUIShadows**: Subtle shadow presets
  - Four sizes: sm, md, lg, xl
  - Custom shadow builder
  - Very subtle for flat design aesthetic

### Added - Documentation 📚
- **GETTING_STARTED.md**: Complete beginner-friendly guide
  - Installation instructions
  - First app tutorial
  - Component examples with code
  - Common patterns and use cases
  - Friendly, fun writing style
- **README_NEW.md**: Updated main documentation
  - Quick start guide
  - Component catalog
  - Theme showcase
  - Utility examples
  - Migration guide

### Enhanced
- All new components follow strict Animal Crossing flat design
- No borders anywhere - pure flat aesthetic
- Comprehensive inline documentation with emoji and fun explanations
- All utilities have practical examples and use cases
- Rounded corners (BorderRadius 12px standard)
- Soft colors with opacity for states
- Zero Material/Cupertino dependencies maintained

### Documentation
- Updated README.md with complete component list (44+ widgets)
- Updated library exports for all new components
- Component count increased from 35+ to 44+

## [0.3.0] - 2024-11-23

### Added - MAJOR: Comprehensive Theme System 🎨
- **ACUIThemePresets** class with 16+ predefined themes
- **Character Themes**: Isabelle, Tom Nook, K.K. Slider, Celeste, Blathers, Timmy & Tommy
  - Each with unique color palettes matching character personalities
  - Full light/dark mode support for every character
- **Seasonal Themes**: Spring, Summer, Autumn, Winter
  - Cherry blossoms, tropical vibes, warm leaves, and snowy aesthetics
  - Perfect for seasonal app updates
- **Utility Themes**: Pastel, Vibrant, High Contrast
  - Practical palettes for accessibility and design preferences
- **Dynamic Theme Builder**: `ACUIThemePresets.custom()` for full customization
- **Monochromatic Generator**: `ACUIThemePresets.monochromatic()` creates full themes from single colors
- **Theme Utilities**: Helper methods for theme switching
  - `getTheme(name)` - Get theme by string name
  - `getThemeDisplayName(name)` - Get display name with emoji
  - Character/seasonal/utility theme lists for UI pickers

### Enhanced
- Example app now includes comprehensive theme gallery
- New Themes page showcasing all available palettes
- Live theme switching demonstration
- Theme preview cards with color swatches
- Documentation for custom theme creation

### Developer Experience
- Static presets for quick implementation
- Dynamic builders for advanced customization
- HSL color manipulation for harmonious palettes
- Every theme supports both light and dark modes
- Simple string-based theme switching API

## [0.2.0] - 2024-11-23

### Changed - MAJOR UPDATE: True Flat Design! 🎨
- **Removed ALL borders from all components** to match Animal Crossing's authentic flat design
- Components affected:
  - ACUICard - pure flat card without borders
  - ACUIButton - all variants now borderless (primary, secondary, text)
  - ACUITextField - clean flat input field
  - ACUICheckbox - flat checkbox design
  - ACUISwitch - borderless toggle
  - ACUISlider - clean thumb without border
  - ACUIAppBar - flat top bar
  - ACUIBottomNavigationBar - clean bottom navigation
  - ACUINavigationDrawer - flat side drawer and items
  - ACUIDialog - borderless dialog
  - ACUIAlert - flat alert dialogs
  - ACUISnackbar - clean notifications
  - ACUIMenu - borderless menu items
  - ACUIChip - flat chip design
  - ACUIAvatar - clean circular avatar
  - ACUIBadge - flat notification badge
  - ACUITabBar - borderless tabs
  - ACUIDatePicker - flat date selector
  - ACUITimePicker - flat time selector
  - ACUITooltip - clean tooltips
- Result: Much cleaner, more authentic Animal Crossing aesthetic
- UI now relies purely on color, spacing, and rounded corners for visual hierarchy

### Design Philosophy
Animal Crossing UI now truly embraces the flat, friendly design of the game series. No borders, no lines - just beautiful colors, soft shapes, and delightful interactions. This is the way Animal Crossing was meant to be! 🌳

## [0.1.1] - 2024-11-23

### Added
- Custom SVG icon system with 8 Animal Crossing-style icons
- ACUISvgIcon widget for rendering custom SVG icons with theme integration
- SVG icons: arrows (left, right, up, down), check, close, calendar, clock
- Documentation for using third-party packages (Hugeicons, Google Fonts)

### Changed
- Date picker now uses custom SVG icons instead of unicode arrows
- Time picker now uses custom SVG icons instead of unicode triangles
- Example app updated to use Hugeicons package for professional icons
- Example app now demonstrates coexistence with third-party packages
- Bottom navigation bar height increased from 60 to 68 pixels to prevent overflow
- README updated with section on third-party package integration

### Dependencies
- Added flutter_svg: ^2.0.10 for SVG rendering
- Example app now includes google_fonts: ^6.1.0 and hugeicons: ^0.0.7

### Fixed
- Bottom navigation bar overflow issue with icon + label layout
- Removed all emoji dependencies from example app

## [0.1.0] - 2024-11-23

### Added
- Initial release of Animal Crossing UI
- Complete theme system with light/dark mode support
- 35+ custom widgets inspired by Animal Crossing design
- Core components:
  - ACUIApp - Root application widget
  - ACUITheme - Theme data provider
- Button components:
  - ACUIButton with variants (primary, secondary, text)
  - Multiple sizes (small, medium, large)
- Form components:
  - ACUITextField with focus states
  - ACUICheckbox with rounded design
  - ACUISwitch with smooth animations
  - ACUISlider with custom thumb
- Card and container components:
  - ACUICard with rounded corners
- Navigation components:
  - ACUIAppBar for top navigation
  - ACUINavigationDrawer for side navigation
  - ACUIBottomNavigationBar for bottom tabs
  - ACUITabBar and ACUITabView for tabs
- Dialog and overlay components:
  - ACUIDialog with custom animations
  - ACUIAlert for confirmation dialogs
  - ACUISnackbar for notifications
  - ACUITooltip for hover messages
  - ACUIMenu for popup menus
- Progress components:
  - ACUIProgressIndicator (circular)
  - ACUILinearProgress (horizontal)
- List and grid components:
  - ACUIListTile and ACUIListView
  - ACUIGridView and ACUIGridViewBuilder
- Picker components:
  - ACUIDatePicker for date selection
  - ACUITimePicker for time selection
- Display components:
  - ACUIBadge for notifications
  - ACUIAvatar for user images
  - ACUIChip for tags
  - ACUIDivider and ACUIVerticalDivider
- Animation utilities:
  - ACUIBounceAnimation
  - ACUIFadeAnimation
  - ACUISlideAnimation
- Theme system:
  - ACUIColors with Animal Crossing palette
  - ACUITextStyles for typography
  - ACUISpacing for consistent spacing
  - ACUIBorderRadius for rounded corners
- Comprehensive example app showcasing all components
- Unit tests for core components
- Complete documentation

### Features
- Zero Material or Cupertino dependencies
- Custom design system from scratch
- Smooth animations and transitions
- Responsive and accessible
- Easy to customize and extend

[0.1.0]: https://github.com/sazardev/animal_crossing_ui/releases/tag/v0.1.0
