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
          final theme = ACUITheme.of(context);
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
          final tinted = context.knobs.boolean(
            label: 'Tinted surface',
            initialValue: false,
          );
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ACUIBellCounter(
                  amount: amount,
                  animated: animated,
                  showIcon: showIcon,
                  backgroundColor: tinted
                      ? theme.secondaryBackgroundColor
                      : null,
                  color: tinted ? theme.bodyTextColor : null,
                ),
                const SizedBox(height: 16),
                StoryCaption(
                  'Animated: $animated · icon: $showIcon · '
                  'tinted: $tinted',
                ),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final amount in const [0, 12, 1200, 14800, 999999]) ...[
                  ACUIBellCounter(amount: amount, animated: false),
                  const SizedBox(height: 12),
                ],
                const ACUIBellCounter(amount: 4500, showIcon: false),
              ],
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
          final theme = ACUITheme.of(context);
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
          final customBackground = context.knobs.boolean(
            label: 'Tinted background',
            initialValue: false,
          );
          return StoryCanvas(
            child: ACUIWeatherWidget(
              condition: condition,
              temperature: temperature,
              location: location.isEmpty ? null : location,
              showDetails: showDetails,
              backgroundColor: customBackground
                  ? theme.secondaryBackgroundColor
                  : null,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Conditions',
        builder: (context) {
          return StoryCanvas(
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: const [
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
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: const [
                  ACUISeasonalBanner(
                    season: Season.spring,
                    message: 'Cherry blossoms are in full bloom.',
                  ),
                  SizedBox(height: 12),
                  ACUISeasonalBanner(
                    season: Season.summer,
                    message: 'Fireworks every Sunday at 7 PM.',
                  ),
                  SizedBox(height: 12),
                  ACUISeasonalBanner(
                    season: Season.autumn,
                    message: 'Leaves are falling and the air is crisp.',
                  ),
                  SizedBox(height: 12),
                  ACUISeasonalBanner(
                    season: Season.winter,
                    message: 'Snow is falling across the island.',
                  ),
                  SizedBox(height: 12),
                  ACUISeasonalBanner(
                    season: Season.winter,
                    message: 'Motif hidden for a quieter banner.',
                    showIcon: false,
                  ),
                ],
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
            child: _VillagerCardPlayground(
              name: name,
              personality: personality,
              species: species,
              catchphrase: catchphrase,
              isFavorite: isFavorite,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                ACUIVillagerCard(
                  name: 'Isabelle',
                  personality: VillagerPersonality.normal,
                  species: 'Dog',
                  catchphrase: 'Oh my!',
                  isFavorite: true,
                  onTap: () {},
                ),
                ACUIVillagerCard(
                  name: 'Raymond',
                  personality: VillagerPersonality.smug,
                  species: 'Cat',
                  catchphrase: 'Crisp',
                  onTap: () {},
                ),
                const ACUIVillagerCard(
                  name: 'K.K. Slider',
                  personality: VillagerPersonality.smug,
                  isFavorite: false,
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _VillagerCardPlayground extends StatefulWidget {
  const _VillagerCardPlayground({
    required this.name,
    required this.personality,
    required this.species,
    required this.catchphrase,
    required this.isFavorite,
  });

  final String name;
  final VillagerPersonality personality;
  final String species;
  final String catchphrase;
  final bool isFavorite;

  @override
  State<_VillagerCardPlayground> createState() =>
      _VillagerCardPlaygroundState();
}

class _VillagerCardPlaygroundState extends State<_VillagerCardPlayground> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIVillagerCard(
          name: widget.name.isEmpty ? 'Villager' : widget.name,
          personality: widget.personality,
          species: widget.species.isEmpty ? null : widget.species,
          catchphrase: widget.catchphrase.isEmpty ? null : widget.catchphrase,
          isFavorite: widget.isFavorite,
          onTap: () => setState(() => _taps++),
        ),
        const SizedBox(height: 16),
        StoryCaption('Villager card taps: $_taps'),
      ],
    );
  }
}
