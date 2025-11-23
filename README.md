# Animal Crossing UI 🌳

A beautiful Flutter UI component library inspired by the Animal Crossing game series. Built from scratch with zero Material or Cupertino dependencies, featuring soft pastels, rounded shapes, delightful animations, **true flat design**, and **extensive theming options** with character-themed palettes!

[![pub package](https://img.shields.io/pub/v/animal_crossing_ui.svg)](https://pub.dev/packages/animal_crossing_ui)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)

## ✨ Features

- 🎨 **Beautiful Flat Design** - True Animal Crossing aesthetic with NO borders, just pure colors and rounded shapes
- 🎭 **16+ Predefined Themes** - Character themes (Isabelle, Tom Nook, K.K. Slider, etc.), seasonal palettes, and utility themes
- � **Dynamic Theme Builder** - Create custom themes programmatically with monochromatic and custom color builders
- �🚀 **Pure Flutter** - Zero dependencies on Material or Cupertino
- 📦 **35+ Components** - Everything you need for a complete app
- 🌙 **Dark Mode** - Every theme supports light and dark modes
- ✨ **Smooth Animations** - Delightful bounce and fade effects
- 🎯 **Easy to Use** - Simple and intuitive API
- 🧹 **Clean & Minimal** - Authentic flat design matching the game's aesthetic

## 📦 Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  animal_crossing_ui: ^0.3.0
```

Then run:

```bash
flutter pub get
```

## 🚀 Quick Start

### Basic App Setup

```dart
import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ACUIApp(
      title: 'My App',
      theme: ACUIThemeData.light(),
      darkTheme: ACUIThemeData.dark(),
      home: const HomePage(),
    );
  }
}
```

### Using Predefined Themes

```dart
// Character Themes
ACUIApp(
  theme: ACUIThemePresets.isabelle(),
  darkTheme: ACUIThemePresets.isabelle(dark: true),
  home: const HomePage(),
)

// Seasonal Themes
ACUIApp(
  theme: ACUIThemePresets.spring(),
  darkTheme: ACUIThemePresets.spring(dark: true),
  home: const HomePage(),
)

// Utility Themes
ACUIApp(
  theme: ACUIThemePresets.pastel(),
  darkTheme: ACUIThemePresets.pastel(dark: true),
  home: const HomePage(),
)
```

### Dynamic Theme Switching

```dart
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _currentTheme = 'isabelle';

  @override
  Widget build(BuildContext context) {
    return ACUIApp(
      theme: ACUIThemePresets.getTheme(_currentTheme, dark: false),
      darkTheme: ACUIThemePresets.getTheme(_currentTheme, dark: true),
      home: HomePage(
        onThemeChanged: (theme) => setState(() => _currentTheme = theme),
      ),
    );
  }
}
```

### Using Components

```dart
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return Container(
      color: theme.backgroundColor,
      child: Column(
        children: [
          ACUIAppBar(
            title: const Text('Hello Animal Crossing!'),
            backgroundColor: theme.primaryColor,
          ),
          Expanded(
            child: Center(
              child: ACUIButton(
                onPressed: () {
                  showACUISnackbar(
                    context: context,
                    message: 'Button pressed!',
                  );
                },
                child: const Text('Press Me'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

## 🎨 Theme System

Animal Crossing UI includes a comprehensive theming system with **16+ predefined themes** and powerful customization options.

### Character Themes

Palettes inspired by beloved Animal Crossing characters:

- **Isabelle 🐶** - Cheerful yellow and warm tones
- **Tom Nook 🦝** - Professional green and brown
- **K.K. Slider 🎸** - Musical blue and white
- **Celeste ⭐** - Starry pink and purple
- **Blathers 🦉** - Scholarly brown and teal
- **Timmy & Tommy 🦝** - Energetic orange and blue

```dart
// Use character themes
ACUIThemePresets.isabelle()
ACUIThemePresets.tomNook()
ACUIThemePresets.kkSlider()
ACUIThemePresets.celeste()
ACUIThemePresets.blathers()
ACUIThemePresets.timmyTommy()
```

### Seasonal Themes

Capture the mood of each season:

- **Spring 🌸** - Cherry blossom and fresh green
- **Summer 🏖️** - Tropical blue and sunny yellow
- **Autumn 🍂** - Warm orange and brown
- **Winter ❄️** - Cool blue and white

```dart
// Use seasonal themes
ACUIThemePresets.spring()
ACUIThemePresets.summer()
ACUIThemePresets.autumn()
ACUIThemePresets.winter()
```

### Utility Themes

Practical palettes for specific needs:

- **Pastel 🎨** - Soft, gentle colors
- **Vibrant �** - Bold, energetic colors
- **High Contrast ⚫⚪** - Maximum readability

```dart
// Use utility themes
ACUIThemePresets.pastel()
ACUIThemePresets.vibrant()
ACUIThemePresets.highContrast()
```

### Custom Theme Builder

Create your own themes programmatically:

```dart
// Monochromatic theme from a single color
final myTheme = ACUIThemePresets.monochromatic(
  baseColor: const Color(0xFF6B8E23),
  dark: false,
);

// Full custom theme with complete control
final customTheme = ACUIThemePresets.custom(
  primaryColor: const Color(0xFFFF6B9D),
  secondaryColor: const Color(0xFFC44569),
  backgroundColor: const Color(0xFFFFFAFC),
  // ... customize every color!
  dark: false,
);
```

### Theme Switching

Get all available themes for a theme picker:

```dart
// Get all character theme names
ACUIThemePresets.characterThemes 
// ['isabelle', 'tomNook', 'kkSlider', 'celeste', 'blathers', 'timmyTommy']

// Get all seasonal theme names
ACUIThemePresets.seasonalThemes
// ['spring', 'summer', 'autumn', 'winter']

// Get all utility theme names
ACUIThemePresets.utilityThemes
// ['pastel', 'vibrant', 'highContrast']

// Get theme by name
ACUIThemePresets.getTheme('isabelle', dark: false)

// Get display name with emoji
ACUIThemePresets.getThemeDisplayName('isabelle') 
// 'Isabelle 🐶'
```

## �📚 Components

### Core
- **ACUIApp** - Root application widget with theme support
- **ACUITheme** - Theme data provider
- **ACUIThemePresets** - Predefined and custom theme builder

### Buttons
- **ACUIButton** - Button with variants (primary, secondary, text) and sizes

### Forms
- **ACUITextField** - Text input with focus states
- **ACUICheckbox** - Rounded checkbox
- **ACUISwitch** - Toggle switch
- **ACUISlider** - Value slider
- **ACUIRadio** / **ACUIRadioListTile** - Radio button for single selection
- **ACUIDropdown** / **ACUIDropdownItem** - Dropdown selector with overlay menu
- **ACUISearchBar** - Search input with clear button

### Cards & Containers
- **ACUICard** - Rounded card container
- **ACUIContainer** - Flexible container with optional decoration

### Navigation
- **ACUIAppBar** - Top app bar
- **ACUINavigationDrawer** - Side navigation
- **ACUIBottomNavigationBar** - Bottom navigation
- **ACUITabBar** / **ACUITabView** - Tab navigation

### Dialogs & Overlays
- **ACUIDialog** - Modal dialog
- **ACUIAlert** - Alert dialog
- **ACUISnackbar** - Toast notification
- **ACUITooltip** - Hover tooltip
- **ACUIMenu** - Popup menu
- **ACUIBanner** - Informational banner with context types

### Progress & Loading
- **ACUIProgressIndicator** - Circular progress
- **ACUILinearProgress** - Linear progress bar
- **ACUILoadingSpinner** - Circular loading spinner

### Lists & Grids
- **ACUIListTile** / **ACUIListView** - List components
- **ACUIGridView** - Grid layout

### Pickers
- **ACUIDatePicker** - Date selection
- **ACUITimePicker** - Time selection

### Display
- **ACUIBadge** - Notification badge
- **ACUIAvatar** - User avatar
- **ACUIChip** - Tag chip
- **ACUIDivider** - Visual separator
- **ACUIEmptyState** - Empty state with optional illustration
- **ACUISection** - Section with title and content
- **ACUIExpansionPanel** - Expandable/collapsible panel

## 🎨 Customization

### Theme

Customize your app's theme:

```dart
final customTheme = ACUIThemeData.light().copyWith(
  primaryColor: ACUIColors.cherryBlossom,
  backgroundColor: ACUIColors.softBeige,
);
```

### Colors

Access the Animal Crossing color palette:

```dart
ACUIColors.leafGreen
ACUIColors.skyBlue
ACUIColors.cherryBlossom
ACUIColors.lavender
ACUIColors.sunsetOrange
```

## 🔌 Using with Third-Party Packages

Animal Crossing UI is designed to work seamlessly with popular third-party packages. We recommend:

### Icons

Use **[Hugeicons](https://pub.dev/packages/hugeicons)** for a comprehensive icon set:

```dart
import 'package:hugeicons/hugeicons.dart';

ACUIListTile(
  leading: HugeIcon(
    icon: HugeIcons.strokeRoundedHome01,
    color: theme.primaryColor,
    size: 24,
  ),
  title: Text('Home'),
)
```

### Fonts

Use **[Google Fonts](https://pub.dev/packages/google_fonts)** for custom typography:

```dart
import 'package:google_fonts/google_fonts.dart';

Text(
  'Welcome!',
  style: GoogleFonts.quicksand(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: theme.textColor,
  ),
)
```

We recommend fonts like **Quicksand**, **Comfortaa**, or **Nunito** for an authentic Animal Crossing feel!

## 📖 Example App

Check out the [example](example/) directory for a comprehensive demo showcasing all components.

To run the example:

```bash
cd example
flutter pub get
flutter run
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

Inspired by the wonderful Animal Crossing game series by Nintendo.
[![GitHub stars](https://img.shields.io/github/stars/robertodoering/animal_crossing_ui.svg?style=social&label=Star&maxAge=2592000)](https://github.com/robertodoering/animal_crossing_ui/stargazers)

Animal Crossing UI is a Flutter component library that provides a collection of widgets and styles inspired by the popular Animal Crossing game series. It allows developers to create apps with a charming and whimsical Animal Crossing aesthetic, without relying on Material or Cupertino design systems, making it suitable for cross-platform applications, including web, mobile, and desktop, while maintaining a consistent look and feel. Animal Crossing UI is perfect for developers looking to add a touch of nostalgia and fun to their Flutter applications, whether for personal projects or commercial apps, while ensuring compatibility across various platforms.

Animal Crossing UI is not dependent on Material or Cupertino design systems, making it a native solution for Flutter applications, allowing for greater flexibility and customization in creating unique user interfaces. All componentes are crafted from scratch to provide a consistent Animal Crossing style across different platforms, ensuring that developers can create apps that stand out with a distinct and charming aesthetic, while maintaining compatibility with Flutter's cross-platform capabilities, making it an ideal choice for developers seeking to create engaging and visually appealing applications without being tied to specific design frameworks. ACUI is built with Flutter's native capabilities, ensuring optimal performance and seamless integration across various platforms, including web, mobile, and desktop, while delivering a delightful Animal Crossing-inspired user experience, making it a versatile choice for developers looking to create unique and engaging applications.

ACUI has a full variety of palettes, widgets and styles to create beautiful Animal Crossing style apps, also includes dark mode support and is fully customizable to fit your app's needs. Not only has components, has animations, themes, and other utilities to help you build your app faster, while keeping the Animal Crossing aesthetic, like buttons, cards, dialogs, icons, and more, all designed to match the Animal Crossing style.

## Defining Animal Crossing Style

Animal Crossing style is characterized by its charming, whimsical, and nostalgic aesthetic, drawing inspiration from the beloved Animal Crossing game series. This style features:

### Core Principles ✨
- **True Flat Design** - NO borders, NO shadows, NO gradients! Just pure colors and shapes
- **Soft Pastel Colors** - Gentle, warm colors that evoke comfort and joy
- **Rounded Shapes** - Everything is friendly and approachable with smooth corners
- **Playful Elements** - Whimsical touches that bring personality to the interface
- **Simplicity** - Clean, uncluttered layouts that focus on content
- **Natural Harmony** - Colors and spacing that feel organic and balanced

ACUI embraces **pure flat design** - the authentic Animal Crossing way! No borders separate elements; instead, we rely on:
- Color contrast for visual hierarchy
- Spacing and padding for separation
- Background colors to define areas
- Rounded corners for friendly shapes

The typography is rounded and friendly (we recommend Google Fonts like Quicksand or Comfortaa), and icons are cute and expressive (Hugeicons works great!). The overall design is easy on the eyes and evokes nostalgia and comfort, making users feel at home.

### The Don'ts of Animal Crossing Style ❌

- **NO borders or outlines** - Animal Crossing is pure flat! Use color and spacing instead
- **NO shadows or gradients** - Keep it flat and simple
- **NO dark or neon colors** - Stick to soft pastels
- **NO sharp or angular shapes** - Everything should be rounded and friendly
- **NO complex effects** - Simplicity is key
- **NO overly formal typography** - Keep it warm and approachable

### Why ACUI is Different 🎯

ACUI has been meticulously designed to follow these principles. Version 0.2.0 removed ALL borders from the library, making it truly flat - just like the actual Animal Crossing games! This creates a cleaner, more authentic experience that captures the essence of the beloved game series.
- Avoid using realistic or detailed illustrations, as they can clash with the playful and whimsical nature of Animal Crossing style.
- Avoid cluttering the interface with too many elements, as it can overwhelm users and detract from the simplicity and ease of use that is a hallmark of Animal Crossing style.
- Avoid using harsh contrasts or high saturation, as they can create a jarring and uncomfortable visual experience that is not in line with the gentle and soothing aesthetic of Animal Crossing style.
- Avoid 3D effects or perspectives, as they can create a sense of depth and complexity that is not in line with the flat and simple design principles of Animal Crossing style.
- Avoid using overly complex navigation or interaction patterns, as they can create confusion and frustration for users, detracting from the overall user experience that Animal Crossing style aims to provide.

# Components

- Buttons
- Cards
- Dialogs
- App Bars
- Lists
- Tabs
- Text Fields
- Sliders
- Switches
- Checkboxes
- Progress Indicators
- Tooltips
- Snackbars
- Menus
- Navigation Drawers
- Bottom Navigation Bars
- Grids
- Modals
- Alerts
- Badges
- Avatars
- Chips
- Date Pickers
- Time Pickers
- Pagination Controls
- Toolbars
- Typography Styles
- Color Palettes
- Themes (Light and Dark Mode)
- Animations and Transitions
- Utilities for faster app development

## Installation

To use Animal Crossing UI in your Flutter project, add the following dependency to your `pubspec.yaml` file:

```yaml
dependencies:
  animal_crossing_ui: ^<latest_version>
```

Then, run `flutter pub get` to install the package.

## Usage

Import the package in your Dart file:

```dart
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ACUIApp(
      title: 'Animal Crossing UI Demo',
      theme: ACUIThemeData.light(),
      darkTheme: ACUIThemeData.dark(),
      home: MyHomePage(),
    );
  }
}
```

Explore the [documentation](https://pub.dev/documentation/animal_crossing_ui/latest/) for more details on available widgets and customization options.

---

GitHub copilot, please help me to develop this pacakage ui for flutter, please help me to create every component needed for this package, including buttons, cards, dialogs, icons, and more, all designed to match the Animal Crossing style, and also help me to create the themes, animations, and other utilities to help build apps faster, while keeping the Animal Crossing aesthetic. I want full code for every component, please help me with that. I want to develop this package with your help, full code for every component needed for this package, including buttons, cards, dialogs, icons, and more, all designed to match the Animal Crossing style, and also help me to create the themes, animations, and other utilities to help build apps faster, while keeping the Animal Crossing aesthetic. I want full code for every component, please help me with that. I want to develop this package with your help, full code for every component needed for this package,

This is not a demo, mvp or example project, I want to develop the full package with your help, full code for every component needed for this package, including buttons, cards, dialogs, icons, and more, all designed to match the Animal Crossing style, and also help me to create the themes, animations, and other utilities to help build apps faster, while keeping the Animal Crossing aesthetic. I want full code for every component, please help me with that. I want to develop this package with your help, full code for every component needed for this package, including buttons, cards, dialogs, icons, and more, all designed to match the Animal Crossing style, and also help me to create the themes, animations, and other utilities to help build apps faster, while keeping the Animal Crossing aesthetic. I want full code for every component, please help me with that. I want to develop this package with your help, full code for every component needed for this package, including buttons, cards, dialogs, icons, and more, all designed to match the Animal Crossing style, and also help me to create the themes, animations, and other utilities to help build apps faster, while keeping the Animal Crossing aesthetic. I want full code for every component, please help me with that. I want to develop this package with your help, full code for every component needed for this package, including buttons, cards, dialogs, icons, and more, all designed to match the Animal.

Remember: The design should avoid using shadows, gradients or complex effects, instead uses flat colors, simple shapes and clean lines to create a playful and approachable look. The typography is often rounded and friendly, and the icons are designed to be cute and expressive. The overall design is meant to be easy on the eyes and evoke a sense of nostalgia and comfort, making users feel at home while using the app. The Animal Crossing style is all about creating a joyful and immersive experience that captures the essence of the game series. Crossing style, and also help me to create the themes, animations, and other utilities to help build apps faster, while keeping the Animal Crossing aesthetic. I want full code for every component, please help.

REMEMBER: DON'T USE MATERIAL OR CUPERTINO WIDGETS OR STYLES, THIS PACKAGE MUST BE A NATIVE SOLUTION FOR FLUTTER, NOT DEPENDENT ON MATERIAL OR CUPERTINO DESIGN SYSTEMS, PLEASE FOLLOW THIS IN EVERY COMPONENT. THIS HAS TO BE CRAFTED FROM SCRATCH TO PROVIDE A CONSISTENT ANIMAL CROSSING STYLE ACROSS DIFFERENT PLATFORMS, ENSURING THAT DEVELOPERS CAN CREATE APPS THAT STAND OUT WITH A DISTINCT AND CHARMING AESTHETIC, WHILE MAINTAINING COMPATIBILITY WITH FLUTTER'S CROSS-PLATFORM CAPABILITIES. NO EXTERNAL DEPENDENCIES ON MATERIAL OR CUPERTINO, PLEASE FOLLOW THIS IN EVERY COMPONENT. ONLY USE DEV DEPENDENCIES FOR TESTING OR BUILDING THE PACKAGE, BUT THE PACKAGE CODE MUST NOT DEPEND ON MATERIAL OR CUPERTINO, PLEASE FOLLOW THIS IN EVERY COMPONENT.

Also, please testing every component you help me to create, write unit tests for every component, to ensure the quality and reliability of the package. Please follow this in every component, please. Don't forget this, please.

Also do integration tests for the package, to ensure that all components work well together and provide a seamless user experience. Please follow this in every component, please. Don't forget this, please, and ui test for view one component at a time, please, please. Every component has his own launcher to test it in isolation, please.