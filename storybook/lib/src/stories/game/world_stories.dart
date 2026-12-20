import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';

WidgetbookComponent buildBellCounterStories() {
  return WidgetbookComponent(
    name: 'ACUIBellCounter',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final amount = context.knobs.int.slider(
            label: 'Amount',
            initialValue: 14800,
            min: 0,
            max: 99999,
            divisions: 20,
          );
          final animated = context.knobs.boolean(
            label: 'Animated',
            initialValue: true,
          );
          final showIcon = context.knobs.boolean(
            label: 'Show icon',
            initialValue: true,
          );
          return StoryCanvas(
            child: ACUIBellCounter(
              amount: amount,
              animated: animated,
              showIcon: showIcon,
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildWeatherStories() {
  return WidgetbookComponent(
    name: 'ACUIWeatherWidget',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final condition = context.knobs.object.dropdown<WeatherCondition>(
            label: 'Condition',
            options: WeatherCondition.values,
            initialOption: WeatherCondition.sunny,
          );
          final temperature = context.knobs.int.slider(
            label: 'Temperature',
            initialValue: 24,
            min: -10,
            max: 40,
          );
          final location = context.knobs.string(
            label: 'Location',
            initialValue: 'Moonbeam Island',
          );
          final showDetails = context.knobs.boolean(
            label: 'Show details',
            initialValue: true,
          );
          return StoryCanvas(
            child: ACUIWeatherWidget(
              condition: condition,
              temperature: temperature,
              location: location.isEmpty ? null : location,
              showDetails: showDetails,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Conditions',
        builder: (context) {
          return const StoryCanvas(
            child: StoryWrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                ACUIWeatherWidget(
                  condition: WeatherCondition.sunny,
                  temperature: 24,
                  location: 'Island',
                ),
                ACUIWeatherWidget(
                  condition: WeatherCondition.cloudy,
                  temperature: 18,
                  location: 'Island',
                ),
                ACUIWeatherWidget(
                  condition: WeatherCondition.rainy,
                  temperature: 15,
                  location: 'Island',
                ),
                ACUIWeatherWidget(
                  condition: WeatherCondition.snowy,
                  temperature: -2,
                  location: 'Island',
                ),
                ACUIWeatherWidget(
                  condition: WeatherCondition.clear,
                  temperature: 12,
                  location: 'Island',
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildSeasonalBannerStories() {
  return WidgetbookComponent(
    name: 'ACUISeasonalBanner',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final season = context.knobs.object.dropdown<Season>(
            label: 'Season',
            options: Season.values,
            initialOption: Season.autumn,
          );
          final message = context.knobs.string(
            label: 'Message',
            initialValue: 'Leaves are falling and the air is crisp.',
          );
          final showIcon = context.knobs.boolean(
            label: 'Show motif',
            initialValue: true,
          );
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: ACUISeasonalBanner(
                season: season,
                message: message.isEmpty ? null : message,
                showIcon: showIcon,
              ),
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildVillagerCardStories() {
  return WidgetbookComponent(
    name: 'ACUIVillagerCard',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final name = context.knobs.string(
            label: 'Name',
            initialValue: 'Isabelle',
          );
          final personality = context.knobs.object
              .dropdown<VillagerPersonality>(
                label: 'Personality',
                options: VillagerPersonality.values,
                initialOption: VillagerPersonality.normal,
              );
          final species = context.knobs.string(
            label: 'Species',
            initialValue: 'Dog',
          );
          final catchphrase = context.knobs.string(
            label: 'Catchphrase',
            initialValue: 'Oh my!',
          );
          final isFavorite = context.knobs.boolean(
            label: 'Favorite',
            initialValue: true,
          );
          return StoryCanvas(
            child: ACUIVillagerCard(
              name: name.isEmpty ? 'Villager' : name,
              personality: personality,
              species: species.isEmpty ? null : species,
              catchphrase: catchphrase.isEmpty ? null : catchphrase,
              isFavorite: isFavorite,
              onTap: () {},
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildFossilDisplayStories() {
  return WidgetbookComponent(
    name: 'ACUIFossilDisplay',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final name = context.knobs.string(
            label: 'Name',
            initialValue: 'T-Rex Skull',
          );
          final donated = context.knobs.boolean(
            label: 'Donated',
            initialValue: true,
          );
          final size = context.knobs.double.slider(
            label: 'Size',
            initialValue: 100,
            min: 80,
            max: 140,
            divisions: 6,
            precision: 0,
          );
          return StoryCanvas(
            child: ACUIFossilDisplay(
              name: name.isEmpty ? 'Fossil' : name,
              isDonated: donated,
              size: size,
              onTap: () {},
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildFruitCounterStories() {
  return WidgetbookComponent(
    name: 'ACUIFruitCounter',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final fruitType = context.knobs.object.dropdown<FruitType>(
            label: 'Fruit',
            options: FruitType.values,
            initialOption: FruitType.apple,
          );
          final showControls = context.knobs.boolean(
            label: 'Show controls',
            initialValue: true,
          );
          return StoryCanvas(
            child: _FruitCounterPlayground(
              fruitType: fruitType,
              showControls: showControls,
            ),
          );
        },
      ),
    ],
  );
}

class _FruitCounterPlayground extends StatefulWidget {
  const _FruitCounterPlayground({
    required this.fruitType,
    required this.showControls,
  });

  final FruitType fruitType;
  final bool showControls;

  @override
  State<_FruitCounterPlayground> createState() =>
      _FruitCounterPlaygroundState();
}

class _FruitCounterPlaygroundState extends State<_FruitCounterPlayground> {
  int _count = 5;

  @override
  Widget build(BuildContext context) {
    return ACUIFruitCounter(
      fruitType: widget.fruitType,
      count: _count,
      showControls: widget.showControls,
      onIncrement: () => setState(() => _count++),
      onDecrement: _count == 0 ? null : () => setState(() => _count--),
    );
  }
}

WidgetbookComponent buildCatalogCardStories() {
  return WidgetbookComponent(
    name: 'ACUICatalogCard',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final name = context.knobs.string(
            label: 'Name',
            initialValue: 'Wooden Chair',
          );
          final category = context.knobs.string(
            label: 'Category',
            initialValue: 'Furniture',
          );
          final price = context.knobs.int.slider(
            label: 'Price',
            initialValue: 1200,
            min: 0,
            max: 99000,
            divisions: 20,
          );
          final isOwned = context.knobs.boolean(
            label: 'Owned',
            initialValue: true,
          );
          return StoryCanvas(
            child: ACUICatalogCard(
              name: name.isEmpty ? 'Item' : name,
              category: category.isEmpty ? null : category,
              price: price,
              isOwned: isOwned,
              onTap: () {},
            ),
          );
        },
      ),
    ],
  );
}

WidgetbookComponent buildMessageBottleStories() {
  return WidgetbookComponent(
    name: 'ACUIMessageBottle',
    useCases: [
      WidgetbookUseCase(
        name: 'Playground',
        builder: (context) {
          final message = context.knobs.string(
            label: 'Message',
            initialValue: 'Meet me by the pier at sunset for a song.',
            maxLines: 3,
          );
          final author = context.knobs.string(
            label: 'Author',
            initialValue: 'K.K.',
          );
          return StoryCanvas(
            child: _MessageBottlePlayground(
              key: ValueKey('$message|$author'),
              message: message.isEmpty ? 'Hello from afar!' : message,
              author: author.isEmpty ? null : author,
            ),
          );
        },
      ),
    ],
  );
}

class _MessageBottlePlayground extends StatefulWidget {
  const _MessageBottlePlayground({
    required this.message,
    required this.author,
    super.key,
  });

  final String message;
  final String? author;

  @override
  State<_MessageBottlePlayground> createState() =>
      _MessageBottlePlaygroundState();
}

class _MessageBottlePlaygroundState extends State<_MessageBottlePlayground> {
  bool _opened = false;

  @override
  Widget build(BuildContext context) {
    return ACUIMessageBottle(
      message: widget.message,
      author: widget.author,
      isOpened: _opened,
      onOpen: () => setState(() => _opened = true),
    );
  }
}
