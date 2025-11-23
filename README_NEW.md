# Animal Crossing UI 🏝️

> **Build delightful apps with the cozy charm of Animal Crossing!**

A complete Flutter UI library with 44+ components, 16+ themes, responsive helpers, and everything you need to create beautiful, friendly apps - no Material or Cupertino required! 🎨✨

[![pub package](https://img.shields.io/pub/v/animal_crossing_ui.svg)](https://pub.dev/packages/animal_crossing_ui)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)

## 🎯 Why Choose ACUI?

**Making apps should feel like decorating your island - fun, creative, and rewarding!**

- 🏝️ **44+ Island-Ready Components** - Buttons, forms, cards, navigation, and more
- 🎨 **16+ Beautiful Themes** - Character-themed, seasonal, and customizable
- 📱 **Responsive by Default** - Looks great on any device
- ✅ **Smart Helpers** - Validation, layouts, and utilities built-in
- 🚀 **Pure Flutter** - Zero Material/Cupertino bloat
- 📚 **Friendly Documentation** - Learn while having fun
- 🌙 **Dark Mode Everything** - All themes support light and dark modes

## ✨ What's New in v0.4.0

**9 brand new components!** 🎉

| Component | Use Case | Example |
|-----------|----------|---------|
| 🔘 **Radio Buttons** | Single choice selection | Pick your favorite fruit |
| 📋 **Dropdowns** | Select from lists | Choose a villager |
| 🔍 **Search Bar** | Filter and find | Search your catalog |
| ⏳ **Loading Spinner** | Show progress | Loading island data |
| 🏝️ **Empty States** | No content yet | First-time user experience |
| 📢 **Banners** | Important messages | Island announcements |
| 📦 **Containers** | Flexible wrappers | Custom layouts |
| 📑 **Sections** | Organized content | Settings categories |
| 🎪 **Expansion Panels** | Collapsible areas | FAQ sections |

**Plus powerful utilities!**

- 📏 **ACUIResponsive** - Adapt to any screen size effortlessly
- ✅ **ACUIValidators** - Email, password, phone validation and more
- 🎨 **ACUILayouts** - Pre-built patterns (forms, grids, lists)
- ☁️ **ACUIShadows** - Subtle depth when you need it

## 📦 Installation

```yaml
dependencies:
  animal_crossing_ui: ^0.4.0
```

```bash
flutter pub get
```

## 🚀 Quick Start

### Your First ACUI App (2 minutes!)

```dart
import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

void main() => runApp(const MyIslandApp());

class MyIslandApp extends StatelessWidget {
  const MyIslandApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ACUIApp(
      title: 'My Island',
      theme: ACUIThemePresets.isabelle,  // 🐶 Cheerful yellow theme!
      home: Column(
        children: [
          ACUIAppBar(title: const Text('Welcome! 🏝️')),
          Expanded(
            child: Center(
              child: ACUIButton(
                onPressed: () => print('Hello!'),
                child: const Text('Say Hello!'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

**That's it!** Run it and see the magic! ✨

## 🎨 Beautiful Themes

Choose from 16+ pre-designed themes or create your own!

### Character Themes 🎮

```dart
ACUIThemePresets.isabelle   // 🐶 Cheerful yellow & coral
ACUIThemePresets.tomNook    // 🦝 Professional green & brown
ACUIThemePresets.kkSlider   // 🎸 Musical blue & white
ACUIThemePresets.celeste    // ⭐ Dreamy pink & purple
ACUIThemePresets.blathers   // 🦉 Scholarly brown & teal
```

### Seasonal Themes 🌸

```dart
ACUIThemePresets.spring     // 🌸 Cherry blossom pink
ACUIThemePresets.summer     // ☀️ Ocean blue
ACUIThemePresets.autumn     // 🍂 Warm orange & brown
ACUIThemePresets.winter     // ❄️ Icy blue & white
```

**All themes have automatic dark mode!**

```dart
ACUIApp(
  theme: ACUIThemePresets.isabelle,       // Light
  darkTheme: ACUIThemePresets.isabelleDark,  // Dark
  home: const HomePage(),
)
```

## 🧱 Essential Components

### 🎯 Buttons

```dart
// Primary action
ACUIButton(
  onPressed: () => print('Planted!'),
  child: const Text('Plant Tree 🌳'),
)

// Secondary action
ACUIButton.secondary(
  onPressed: () => print('Cancelled'),
  child: const Text('Cancel'),
)

// Sizes: small, medium, large
ACUIButton(
  size: ACUIButtonSize.large,
  child: const Text('Big Button!'),
)
```

### 📝 Forms

```dart
// Text input
ACUITextField(
  placeholder: 'Enter island name...',
  onChanged: (text) => print(text),
)

// Radio selection
ACUIRadioListTile<String>(
  title: const Text('Apple 🍎'),
  value: 'apple',
  groupValue: selected,
  onChanged: (val) => setState(() => selected = val),
)

// Dropdown
ACUIDropdown<String>(
  hint: const Text('Choose fruit'),
  items: [
    ACUIDropdownItem(value: 'apple', child: const Text('Apple 🍎')),
    ACUIDropdownItem(value: 'orange', child: const Text('Orange 🍊')),
  ],
  onChanged: (val) => print(val),
)

// Search
ACUISearchBar(
  placeholder: 'Search catalog...',
  onChanged: (query) => filterItems(query),
)
```

### 🎴 Cards & Containers

```dart
// Simple card
ACUICard(
  child: Text('Card content'),
)

// Custom container
ACUIContainer(
  color: Colors.blue,
  borderRadius: BorderRadius.circular(20),
  padding: EdgeInsets.all(16),
  child: Text('Custom box!'),
)
```

### 📢 Feedback

```dart
// Banners
ACUIBanner(
  type: ACUIBannerType.success,
  message: 'Island rating: 5 stars! 🌟',
)

// Loading
const ACUILoadingSpinner()

// Empty state
ACUIEmptyState(
  icon: const Text('🏝️', style: TextStyle(fontSize: 80)),
  title: 'No islands yet!',
  message: 'Create your first island to get started!',
  actionLabel: 'Create Island',
  action: () => createIsland(),
)
```

## 🛠️ Powerful Utilities

### 📏 Responsive Design

```dart
// Check device type
if (ACUIResponsive.isMobile(context)) {
  // Show mobile layout
}

// Pick value by screen size
final fontSize = ACUIResponsive.value(
  context: context,
  mobile: 14.0,
  tablet: 16.0,
  desktop: 18.0,
);

// Responsive padding
EdgeInsets padding = ACUIResponsive.padding(context);
```

### ✅ Form Validation

```dart
// Email validation
if (ACUIValidators.isValidEmail(email)) {
  print('Email is valid! 📧');
}

// Password strength (0-4)
int strength = ACUIValidators.passwordStrength(password);

// With error messages
String? error = ACUIValidators.email(emailInput);
if (error != null) {
  showError(error);  // "That doesn't look like a valid email! 🤔"
}
```

### 🎨 Layout Presets

```dart
// Form layout
ACUILayouts.form(
  children: [
    ACUITextField(placeholder: 'Name'),
    ACUITextField(placeholder: 'Email'),
    ACUIButton(child: Text('Submit')),
  ],
)

// Card grid
ACUILayouts.cardGrid(
  itemCount: items.length,
  columns: 3,
  itemBuilder: (context, index) => ACUICard(
    child: Text(items[index]),
  ),
)

// Sectioned list
ACUILayouts.sectionedList(
  sections: [
    ACUILayoutSection(
      title: 'ISLAND SETTINGS',
      items: [
        ACUIListTile(title: Text('Island Name')),
        ACUIListTile(title: Text('Island Tune')),
      ],
    ),
  ],
)
```

## 📚 Documentation

- **[Getting Started Guide](GETTING_STARTED.md)** - Complete beginner-friendly tutorial
- **[Theme Guide](THEME_GUIDE.md)** - All about themes and customization
- **[API Documentation](https://pub.dev/documentation/animal_crossing_ui/latest/)** - Full API reference
- **[Example App](example/)** - See all components in action

## 🎪 Example Patterns

### Login Screen

```dart
ACUILayouts.form(
  children: [
    const Text('Welcome Back! 👋', style: TextStyle(fontSize: 32)),
    ACUICard(
      child: Column(
        children: [
          ACUITextField(placeholder: 'Email'),
          const SizedBox(height: 16),
          ACUITextField(placeholder: 'Password', obscureText: true),
        ],
      ),
    ),
    ACUIButton(
      onPressed: () => login(),
      child: const Text('Log In 🔐'),
    ),
  ],
)
```

### Settings Screen

```dart
ACUILayouts.sectionedList(
  sections: [
    ACUILayoutSection(
      title: 'ISLAND',
      items: [
        ACUIListTile(
          leading: Text('🏝️'),
          title: Text('Island Name'),
          subtitle: Text('Paradise Island'),
        ),
      ],
    ),
    ACUILayoutSection(
      title: 'APP',
      items: [
        ACUIListTile(
          leading: Text('🌙'),
          title: Text('Dark Mode'),
          trailing: ACUISwitch(value: dark, onChanged: setDark),
        ),
      ],
    ),
  ],
)
```

## 🎯 Component Catalog

### Basic Components (20+)
- ✅ ACUIButton (primary, secondary, text)
- ✅ ACUICard
- ✅ ACUIContainer
- ✅ ACUIAppBar
- ✅ ACUITextField
- ✅ ACUISearchBar
- ✅ ACUICheckbox
- ✅ ACUISwitch
- ✅ ACUIRadio & ACUIRadioListTile
- ✅ ACUISlider
- ✅ ACUIDropdown

### Lists & Navigation (10+)
- ✅ ACUIListTile & ACUIListView
- ✅ ACUIGridView
- ✅ ACUITabBar & ACUITabView
- ✅ ACUIBottomNavigationBar
- ✅ ACUINavigationDrawer
- ✅ ACUISection
- ✅ ACUIExpansionPanel

### Feedback & Display (10+)
- ✅ ACUIDialog & ACUIAlert
- ✅ ACUIBanner
- ✅ ACUISnackbar
- ✅ ACUITooltip
- ✅ ACUIMenu
- ✅ ACUILoadingSpinner
- ✅ ACUIProgressIndicator
- ✅ ACUILinearProgress
- ✅ ACUIEmptyState
- ✅ ACUIBadge
- ✅ ACUIAvatar
- ✅ ACUIChip

### Pickers & Input (4+)
- ✅ ACUIDatePicker
- ✅ ACUITimePicker
- ✅ ACUIDivider

### Utilities (10+)
- ✅ ACUIThemePresets (16+ themes)
- ✅ ACUIResponsive
- ✅ ACUIValidators
- ✅ ACUILayouts
- ✅ ACUIShadows
- ✅ ACUIAnimations
- ✅ ACUISpacing
- ✅ ACUIBorderRadius
- ✅ ACUIColors
- ✅ ACUITextStyles

**Total: 44+ components + 10+ utilities = 54+ tools!** 🎉

## 🤝 Contributing

We welcome contributions! Whether it's:

- 🐛 Bug reports
- 💡 Feature suggestions
- 📝 Documentation improvements
- 🎨 New themes or components

Please open an issue or pull request on [GitHub](https://github.com/yourusername/animal_crossing_ui)!

## 📄 License

MIT License - See [LICENSE](LICENSE) file for details.

## 🌟 Show Your Support

If you love Animal Crossing UI, give it a ⭐ on GitHub!

---

**Built with 💚 for the Flutter community**

*May your code be as delightful as a 5-star island!* 🏝️✨
