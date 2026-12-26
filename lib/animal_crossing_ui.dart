/// Animal Crossing UI - a modular Flutter component library inspired by the
/// warm, hand-crafted aesthetic of Animal Crossing and Animal Island.
///
/// Architecture:
/// - `core/`      application shell, theme scope and shared modal routes
/// - `theme/`     design tokens (colors, palette, typography, spacing, motion)
/// - `utils/`     painters, shadows, radii, responsive helpers, transitions
/// - `widgets/`   self-contained UI components, each with local `parts/` for
///                style resolvers, sub-widgets and painters
library;

// ---------------------------------------------------------------------------
// Core
// ---------------------------------------------------------------------------
export 'src/core/acui_app.dart';
export 'src/core/acui_modal_route.dart';

// ---------------------------------------------------------------------------
// Sound feedback
// ---------------------------------------------------------------------------
export 'src/feedback/acui_sound.dart';
export 'src/feedback/acui_sound_player.dart';
export 'src/feedback/acui_sound_scope.dart';

// ---------------------------------------------------------------------------
// Theme & design tokens
// ---------------------------------------------------------------------------
export 'src/theme/acui_color_utils.dart';
export 'src/theme/acui_colors.dart';
export 'src/theme/acui_motion.dart';
export 'src/theme/acui_palette.dart';
export 'src/theme/acui_reference_tokens.dart';
export 'src/theme/acui_spacing.dart';
export 'src/theme/acui_text_styles.dart';
export 'src/theme/acui_theme_data.dart';
export 'src/theme/acui_theme_presets.dart';

// ---------------------------------------------------------------------------
// Utilities, painters & motion widgets
// ---------------------------------------------------------------------------
export 'src/utils/acui_animations.dart';
export 'src/utils/acui_border_radius.dart';
export 'src/utils/acui_layouts.dart';
export 'src/utils/acui_page_transitions.dart';
export 'src/utils/acui_painters.dart';
export 'src/utils/acui_responsive.dart';
export 'src/utils/acui_shadows.dart';
export 'src/utils/acui_validators.dart';

// ---------------------------------------------------------------------------
// Shared primitives
// ---------------------------------------------------------------------------
export 'src/widgets/common/acui_hover_builder.dart';
export 'src/widgets/common/acui_icon.dart';
export 'src/widgets/dialogs/acui_modal_parts.dart';

// ---------------------------------------------------------------------------
// Actions & inputs
// ---------------------------------------------------------------------------
export 'src/widgets/buttons/acui_button.dart';
export 'src/widgets/checkbox/acui_checkbox.dart';
export 'src/widgets/dropdown/acui_dropdown.dart';
export 'src/widgets/radio/acui_radio.dart';
export 'src/widgets/search/acui_search_bar.dart';
export 'src/widgets/slider/acui_slider.dart';
export 'src/widgets/switch/acui_switch.dart';
export 'src/widgets/text_field/acui_text_field.dart';

// ---------------------------------------------------------------------------
// Surfaces & display
// ---------------------------------------------------------------------------
export 'src/widgets/app_bar/acui_app_bar.dart';
export 'src/widgets/avatar/acui_avatar.dart';
export 'src/widgets/badge/acui_badge.dart';
export 'src/widgets/cards/acui_card.dart';
export 'src/widgets/chip/acui_chip.dart';
export 'src/widgets/container/acui_container.dart';
export 'src/widgets/dialog_box/acui_dialog_box.dart';
export 'src/widgets/divider/acui_divider.dart';
export 'src/widgets/empty_state/acui_empty_state.dart';
export 'src/widgets/expansion_panel/acui_expansion_panel.dart';
export 'src/widgets/grid/acui_grid_view.dart';
export 'src/widgets/list/acui_list_tile.dart';
export 'src/widgets/list/acui_list_view.dart';
export 'src/widgets/progress/acui_linear_progress.dart';
export 'src/widgets/progress/acui_progress_indicator.dart';
export 'src/widgets/section/acui_section.dart';
export 'src/widgets/skeleton/acui_skeleton.dart';
export 'src/widgets/tabs/acui_tab_bar.dart';
export 'src/widgets/tabs/acui_tab_view.dart';
export 'src/widgets/tag/acui_tag.dart';
export 'src/widgets/title/acui_title.dart';

// ---------------------------------------------------------------------------
// Feedback & overlays
// ---------------------------------------------------------------------------
export 'src/widgets/alert/acui_alert.dart';
export 'src/widgets/banner/acui_banner.dart';
export 'src/widgets/dialogs/acui_dialog.dart';
export 'src/widgets/loading/acui_loading_spinner.dart';
export 'src/widgets/snackbar/acui_snackbar.dart';
export 'src/widgets/toast/acui_toast.dart';
export 'src/widgets/tooltip/acui_tooltip.dart';

// ---------------------------------------------------------------------------
// Navigation & layout
// ---------------------------------------------------------------------------
export 'src/widgets/drawer/acui_drawer.dart';
export 'src/widgets/menu/acui_menu.dart';
export 'src/widgets/navigation/acui_bottom_navigation_bar.dart';
export 'src/widgets/navigation/acui_navigation_drawer.dart';
export 'src/widgets/scaffold/acui_scaffold.dart';

// ---------------------------------------------------------------------------
// Pickers
// ---------------------------------------------------------------------------
export 'src/widgets/pickers/acui_date_picker.dart';
export 'src/widgets/pickers/acui_time_picker.dart';

// ---------------------------------------------------------------------------
// Game-themed components
// ---------------------------------------------------------------------------
export 'src/widgets/achievement_badge/acui_achievement_badge.dart';
export 'src/widgets/bell_counter/acui_bell_counter.dart';
export 'src/widgets/catalog_card/acui_catalog_card.dart';
export 'src/widgets/fossil_display/acui_fossil_display.dart';
export 'src/widgets/fruit_counter/acui_fruit_counter.dart';
export 'src/widgets/inventory_grid/acui_inventory_grid.dart';
export 'src/widgets/message_bottle/acui_message_bottle.dart';
export 'src/widgets/nook_phone/acui_nook_phone.dart';
export 'src/widgets/progress_tracker/acui_progress_tracker.dart';
export 'src/widgets/reaction_wheel/acui_reaction_wheel.dart';
export 'src/widgets/seasonal_banner/acui_seasonal_banner.dart';
export 'src/widgets/star_rating/acui_star_rating.dart';
export 'src/widgets/villager_card/acui_villager_card.dart';
export 'src/widgets/weather/acui_weather_widget.dart';

// ---------------------------------------------------------------------------
// Data display
// ---------------------------------------------------------------------------
export 'src/widgets/table/acui_data_table.dart';
export 'src/widgets/table/acui_table.dart';
export 'src/widgets/table/acui_table_utils.dart';
