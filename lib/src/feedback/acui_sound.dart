/// Semantic sound events emitted by Animal Crossing UI components.
///
/// Widgets never reference audio files directly: they only report intent
/// (`tap`, `toggle`, `success`...). The application decides how each event is
/// rendered by providing an [ACUISoundPlayer] through
/// `ACUISoundScope` / `ACUIApp.sounds` (see `acui_sound_scope.dart`).
enum ACUISound {
  /// Very soft tick while hovering an interactive surface. Off by default;
  /// enable it with `ACUISoundConfig.playOnHover`.
  hover,

  /// Short pluck for pressing a button, tag or card.
  tap,

  /// Soft chime when selecting a list row, radio, tab or inventory slot.
  select,

  /// Wooden toggle for checkboxes and switches.
  toggle,

  /// Gentle rising whoosh for dialogs, drawers, menus and notices.
  open,

  /// Gentle falling whoosh when dismissing a surface.
  close,

  /// Warm ascending arpeggio for successful actions.
  success,

  /// Soft descending two-note chime for warnings.
  warning,

  /// Mellow descending pair for errors. Avoid harsh buzzers.
  error,

  /// Sparkling arpeggio for achievements, reactions and rewards.
  reward,

  /// Small bell for currency changes and purchases.
  bell,
}
