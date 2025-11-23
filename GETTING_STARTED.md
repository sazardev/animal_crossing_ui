# 🏝️ Getting Started with Animal Crossing UI

> **Welcome to your island development adventure!** 🎉
> 
> This guide will help you build beautiful, cozy apps using Animal Crossing UI. 
> Don't worry - we'll keep it simple and fun, just like the game!

## 📦 Installation

First, let's add Animal Crossing UI to your project! Open your `pubspec.yaml` and add:

```yaml
dependencies:
  animal_crossing_ui: ^0.4.0
```

Then run:
```bash
flutter pub get
```

**That's it!** You're ready to start building! 🎊

## 🎨 Your First ACUI App

Let's build a simple app! It's as easy as decorating your first room:

```dart
import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

void main() {
  runApp(const MyIslandApp());
}

class MyIslandApp extends StatelessWidget {
  const MyIslandApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ACUIApp(
      title: 'My Island',
      theme: ACUIThemePresets.isabelle,  // Cheerful yellow theme! 🐶
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ACUIAppBar(
          title: const Text('Welcome to My Island! 🏝️'),
        ),
        Expanded(
          child: Center(
            child: ACUIButton(
              onPressed: () {
                showACUISnackbar(
                  context: context,
                  message: 'Hello from your island! 👋',
                );
              },
              child: const Text('Say Hello!'),
            ),
          ),
        ),
      ],
    );
  }
}
```

**Run it!** You'll see a cheerful app with Isabelle's yellow theme! 🐶✨

## 🎭 Choosing Your Theme

Animal Crossing UI comes with **16+ beautiful themes**! Pick one that matches your app's personality:

### Character Themes 🎮

```dart
// Cheerful and welcoming - perfect for social apps!
theme: ACUIThemePresets.isabelle  // 🐶 Yellow & coral

// Professional and trustworthy - great for business apps!
theme: ACUIThemePresets.tomNook  // 🦝 Green & brown

// Creative and artistic - ideal for creative apps!
theme: ACUIThemePresets.kkSlider  // 🎸 Blue & white

// Dreamy and whimsical - beautiful for lifestyle apps!
theme: ACUIThemePresets.celeste  // ⭐ Pink & purple
```

### Seasonal Themes 🌸

```dart
// Fresh and blooming - spring vibes!
theme: ACUIThemePresets.spring  // 🌸 Cherry blossom pink

// Bright and sunny - summer energy!
theme: ACUIThemePresets.summer  // ☀️ Ocean blue

// Warm and cozy - autumn comfort!
theme: ACUIThemePresets.autumn  // 🍂 Orange & brown

// Cool and peaceful - winter serenity!
theme: ACUIThemePresets.winter  // ❄️ Icy blue & white
```

**All themes support dark mode automatically!** Just set:

```dart
ACUIApp(
  theme: ACUIThemePresets.isabelle,       // Light mode
  darkTheme: ACUIThemePresets.isabelleDark,  // Dark mode
  home: const HomePage(),
)
```

## 🧱 Building Blocks - The Essential Components

### Buttons 🎯

Buttons are your way to let users take action! Like choosing dialogue options with villagers.

```dart
// Primary button - your main action!
ACUIButton(
  onPressed: () => print('Pressed!'),
  child: const Text('Plant Tree 🌳'),
)

// Secondary button - for alternative actions
ACUIButton.secondary(
  onPressed: () => print('Cancelled'),
  child: const Text('Cancel'),
)

// Text button - subtle actions
ACUIButton.text(
  onPressed: () => print('Info'),
  child: const Text('Learn More'),
)

// Sizes matter! Pick what feels right:
ACUIButton(
  size: ACUIButtonSize.small,    // Compact button
  size: ACUIButtonSize.medium,   // Standard (default)
  size: ACUIButtonSize.large,    // Big and bold!
  child: const Text('Click Me'),
)
```

### Text Fields 📝

Let users type in information, like naming their island!

```dart
final controller = TextEditingController();

ACUITextField(
  controller: controller,
  placeholder: 'Enter your island name...',
  onChanged: (text) {
    print('Island name: $text');
  },
)

// With validation!
ACUITextField(
  placeholder: 'Enter email...',
  onChanged: (email) {
    if (!ACUIValidators.isValidEmail(email)) {
      print('Not a valid email! 📧');
    }
  },
)
```

### Cards 🎴

Cards are perfect for grouping related content, like items in your inventory!

```dart
ACUICard(
  child: Column(
    children: [
      const Text('Item: Red Apple 🍎'),
      const Text('Price: 100 Bells'),
      ACUIButton(
        onPressed: () => print('Bought!'),
        child: const Text('Buy'),
      ),
    ],
  ),
)
```

### Radio Buttons 🔘

When users need to pick ONE option from several choices!

```dart
String? selectedFruit = 'apple';

Column(
  children: [
    ACUIRadioListTile<String>(
      title: const Text('Apple 🍎'),
      subtitle: const Text('Sweet and crunchy!'),
      value: 'apple',
      groupValue: selectedFruit,
      onChanged: (value) => setState(() => selectedFruit = value),
    ),
    ACUIRadioListTile<String>(
      title: const Text('Orange 🍊'),
      subtitle: const Text('Juicy and fresh!'),
      value: 'orange',
      groupValue: selectedFruit,
      onChanged: (value) => setState(() => selectedFruit = value),
    ),
  ],
)
```

### Dropdowns 📋

Perfect for selecting from a longer list of options!

```dart
String? selectedVillager = 'isabelle';

ACUIDropdown<String>(
  value: selectedVillager,
  hint: const Text('Choose your favorite villager'),
  items: [
    ACUIDropdownItem(
      value: 'isabelle',
      child: const Text('Isabelle 🐶'),
    ),
    ACUIDropdownItem(
      value: 'tom_nook',
      child: const Text('Tom Nook 🦝'),
    ),
    ACUIDropdownItem(
      value: 'kk_slider',
      child: const Text('K.K. Slider 🎸'),
    ),
  ],
  onChanged: (value) => setState(() => selectedVillager = value),
)
```

### Search Bar 🔍

Let users search through content, like finding items in your catalog!

```dart
final searchController = TextEditingController();

ACUISearchBar(
  controller: searchController,
  placeholder: 'Search for furniture...',
  onChanged: (query) {
    // Filter your list based on query
    print('Searching for: $query');
  },
  onSubmitted: (query) {
    // User pressed enter!
    print('Submitted search: $query');
  },
)
```

## 🎪 Showing Information

### Banners 📢

Show important messages to users! Like the bulletin board on your island.

```dart
// Info banner - general information
ACUIBanner(
  type: ACUIBannerType.info,
  title: 'Island News 📰',
  message: 'K.K. Slider is performing tonight!',
)

// Success banner - something went well!
ACUIBanner(
  type: ACUIBannerType.success,
  message: 'Island rating increased to 5 stars! 🌟',
)

// Warning banner - heads up!
ACUIBanner(
  type: ACUIBannerType.warning,
  message: 'Fossil hasn\'t been assessed yet! 🦴',
)

// Error banner - oops!
ACUIBanner(
  type: ACUIBannerType.error,
  message: 'Not enough Bells! You need 10,000 more. 💰',
  onDismiss: () => print('Banner dismissed'),
)
```

### Empty States 🏝️

Show when there's no content yet - friendly and encouraging!

```dart
ACUIEmptyState(
  icon: const Text('🏝️', style: TextStyle(fontSize: 80)),
  title: 'No islands yet!',
  message: 'Start your adventure by creating your first island!',
  actionLabel: 'Create Island',
  action: () {
    // Navigate to island creation
  },
)
```

### Loading Spinners ⏳

Show when something is loading - cute and animated!

```dart
// Default spinner
const ACUILoadingSpinner()

// Custom size and color
ACUILoadingSpinner(
  size: 50,
  color: Colors.green,
)
```

## 🎨 Layout Helpers

Make complex layouts super easy with our presets!

### Form Layout 📱

Perfect for registration, login, settings pages!

```dart
ACUILayouts.form(
  children: [
    ACUITextField(placeholder: 'Island Name'),
    ACUITextField(placeholder: 'Player Name'),
    ACUIDropdown(
      hint: const Text('Choose Hemisphere'),
      items: [
        ACUIDropdownItem(value: 'north', child: const Text('Northern')),
        ACUIDropdownItem(value: 'south', child: const Text('Southern')),
      ],
    ),
    ACUIButton(
      onPressed: () => print('Create!'),
      child: const Text('Create Island! 🏝️'),
    ),
  ],
)
```

### Card Grid 🎴

Great for showing collections, catalogs, shops!

```dart
ACUILayouts.cardGrid(
  itemCount: fruits.length,
  columns: 3,
  itemBuilder: (context, index) {
    return ACUICard(
      child: Column(
        children: [
          Text(fruits[index].emoji, style: TextStyle(fontSize: 40)),
          Text(fruits[index].name),
        ],
      ),
    );
  },
)
```

## 🛠️ Useful Utilities

### Responsive Design 📏

Make your app look great on any device!

```dart
// Check device type
if (ACUIResponsive.isMobile(context)) {
  print('On a phone! 📱');
}

// Pick value based on screen size
final fontSize = ACUIResponsive.value(
  context: context,
  mobile: 14.0,    // Phone
  tablet: 16.0,    // Tablet
  desktop: 18.0,   // Desktop
);
```

### Form Validation ✅

Make sure users enter correct information!

```dart
// Email validation
if (ACUIValidators.isValidEmail(email)) {
  print('Email looks good! 📧');
}

// Password strength (0-4)
final strength = ACUIValidators.passwordStrength(password);
if (strength >= 3) {
  print('Strong password! 💪');
}

// Use with forms
ACUITextField(
  placeholder: 'Email',
  onChanged: (value) {
    final error = ACUIValidators.email(value);
    if (error != null) {
      print(error);  // "That doesn't look like a valid email! 🤔"
    }
  },
)
```

## 🎯 Common Patterns

### Login Screen

```dart
class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ACUILayouts.scrollable(
      children: [
        const Text(
          'Welcome Back! 👋',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        ACUICard(
          child: Column(
            children: [
              ACUITextField(
                controller: _emailController,
                placeholder: 'Email address',
              ),
              const SizedBox(height: 16),
              ACUITextField(
                controller: _passwordController,
                placeholder: 'Password',
                obscureText: true,
              ),
            ],
          ),
        ),
        ACUIButton(
          onPressed: _handleLogin,
          child: const Text('Log In 🔐'),
        ),
        ACUIButton.text(
          onPressed: () => print('Forgot password'),
          child: const Text('Forgot password?'),
        ),
      ],
    );
  }

  void _handleLogin() {
    final email = _emailController.text;
    final password = _passwordController.text;

    // Validate
    if (!ACUIValidators.isValidEmail(email)) {
      showACUISnackbar(
        context: context,
        message: 'Please enter a valid email! 📧',
      );
      return;
    }

    // TODO: Implement actual login
    print('Logging in...');
  }
}
```

### Settings Screen

```dart
ACUILayouts.sectionedList(
  sections: [
    ACUILayoutSection(
      title: 'ISLAND SETTINGS',
      items: [
        ACUIListTile(
          leading: const Text('🏝️'),
          title: const Text('Island Name'),
          subtitle: const Text('Paradise Island'),
          onTap: () => print('Change name'),
        ),
        ACUIListTile(
          leading: const Text('🎵'),
          title: const Text('Island Tune'),
          onTap: () => print('Change tune'),
        ),
      ],
    ),
    ACUILayoutSection(
      title: 'APP SETTINGS',
      items: [
        ACUIListTile(
          leading: const Text('🌙'),
          title: const Text('Dark Mode'),
          trailing: ACUISwitch(
            value: isDarkMode,
            onChanged: (value) => setState(() => isDarkMode = value),
          ),
        ),
        ACUIListTile(
          leading: const Text('🔔'),
          title: const Text('Notifications'),
          trailing: ACUISwitch(
            value: notificationsEnabled,
            onChanged: (value) => setState(() => notificationsEnabled = value),
          ),
        ),
      ],
    ),
  ],
)
```

## 🎊 What's Next?

**Congratulations!** You've learned the basics of Animal Crossing UI! 🎉

Here's what you can do next:

- 📖 **Explore all 44+ components** - Check out the full example app
- 🎨 **Try different themes** - Find the perfect look for your app
- 🛠️ **Build something cool** - Put your knowledge to practice!
- 📚 **Read the API docs** - Dive deeper into each component

**Need help?** Open an issue on GitHub! The community is friendly and helpful! 👥

---

**Happy building, and may your code be as delightful as a 5-star island! 🌟🏝️**
