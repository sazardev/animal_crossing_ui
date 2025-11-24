import 'package:flutter/widgets.dart';
import 'package:animal_crossing_ui/animal_crossing_ui.dart';

/// 🎮 Animal Crossing Game Components Page - Game-inspired UI elements!
class ACGameComponentsPage extends StatefulWidget {
  const ACGameComponentsPage({super.key});

  @override
  State<ACGameComponentsPage> createState() => _ACGameComponentsPageState();
}

class _ACGameComponentsPageState extends State<ACGameComponentsPage> {
  int _bellAmount = 50000;
  double _islandRating = 3.5;
  bool _dialogComplete = false;
  int? _selectedInventoryIndex;
  bool _bottleOpened = false;
  String? _selectedReaction;

  @override
  Widget build(BuildContext context) {
    final theme = ACUITheme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ACUISpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Animal Crossing Components 🎮',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: theme.primaryColor,
            ),
          ),
          const SizedBox(height: ACUISpacing.md),
          Text(
            'UI elements inspired directly from the game!',
            style: TextStyle(fontSize: 14, color: theme.textSecondaryColor),
          ),
          const SizedBox(height: ACUISpacing.xl),

          // Bell Counter Section
          ACUISection(
            title: 'Bell Counter 💰',
            description: 'Animated currency counter with bell icon',
            content: ACUICard(
              child: Column(
                children: [
                  ACUIBellCounter(
                    amount: _bellAmount,
                    animated: true,
                    showIcon: true,
                  ),
                  const SizedBox(height: ACUISpacing.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ACUIButton(
                        onPressed: () {
                          setState(() {
                            _bellAmount = (_bellAmount - 10000).clamp(
                              0,
                              999999,
                            );
                          });
                        },
                        variant: ACUIButtonVariant.secondary,
                        size: ACUIButtonSize.small,
                        child: const Text('- 10,000'),
                      ),
                      const SizedBox(width: ACUISpacing.md),
                      ACUIButton(
                        onPressed: () {
                          setState(() {
                            _bellAmount = (_bellAmount + 10000).clamp(
                              0,
                              999999,
                            );
                          });
                        },
                        size: ACUIButtonSize.small,
                        child: const Text('+ 10,000'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Dialog Box Section
          ACUISection(
            title: 'Dialog Box 💬',
            description: 'Typing text animation like character dialogs',
            content: Column(
              children: [
                ACUIDialogBox(
                  key: ValueKey(_dialogComplete),
                  character: 'Isabelle',
                  message:
                      'Welcome to your island! I hope you enjoy your stay here. Let me know if you need anything!',
                  textSpeed: TextSpeed.normal,
                  showCursor: true,
                  onComplete: () {
                    setState(() {
                      _dialogComplete = true;
                    });
                  },
                ),
                const SizedBox(height: ACUISpacing.md),
                ACUIButton(
                  onPressed: () {
                    setState(() {
                      _dialogComplete = false;
                    });
                  },
                  size: ACUIButtonSize.small,
                  variant: ACUIButtonVariant.secondary,
                  child: const Text('Replay Animation'),
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Star Rating Section
          ACUISection(
            title: 'Star Rating ⭐',
            description: 'Island rating system with stars',
            content: ACUICard(
              child: Column(
                children: [
                  Text(
                    'Your Island Rating',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: theme.textColor,
                    ),
                  ),
                  const SizedBox(height: ACUISpacing.md),
                  ACUIStarRating(
                    rating: _islandRating,
                    maxStars: 5,
                    starSize: 40,
                    allowHalfStars: true,
                    onRatingChanged: (rating) {
                      setState(() {
                        _islandRating = rating;
                      });
                    },
                  ),
                  const SizedBox(height: ACUISpacing.md),
                  Text(
                    '${_islandRating.toStringAsFixed(1)} / 5.0',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: theme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: ACUISpacing.sm),
                  Text(
                    'Tap stars to change rating',
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: ACUISpacing.xl),

          // Inventory Grid
          ACUICard(
            child: Column(
              children: [
                Text(
                  '🎒 Inventory Grid',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                ACUIInventoryGrid(
                  items: List.generate(40, (index) {
                    if (index % 3 == 0) return null;
                    return ACUIInventoryItem(
                      id: 'item_$index',
                      name: 'Item $index',
                      quantity: index % 5 + 1,
                      color: Color.lerp(
                        theme.primaryColor,
                        theme.secondaryColor,
                        index / 40,
                      ),
                    );
                  }),
                  selectedIndex: _selectedInventoryIndex,
                  onItemTap: (index) {
                    setState(() {
                      _selectedInventoryIndex = index;
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.lg),

          // Catalog Cards
          ACUICard(
            child: Column(
              children: [
                Text(
                  '� Catalog Cards',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ACUICatalogCard(
                        name: 'Wooden Chair',
                        price: 960,
                        category: 'Furniture',
                        isOwned: true,
                      ),
                      const SizedBox(width: ACUISpacing.sm),
                      ACUICatalogCard(
                        name: 'Fossil',
                        price: 1500,
                        category: 'Items',
                      ),
                      const SizedBox(width: ACUISpacing.sm),
                      ACUICatalogCard(
                        name: 'Apple Tree',
                        price: 2400,
                        category: 'Plants',
                        isOwned: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.lg),

          // Reaction Wheel
          ACUICard(
            child: Column(
              children: [
                Text(
                  '😊 Reaction Wheel',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                ACUIReactionWheel(
                  reactions: const [
                    ACUIReaction(id: 'joy', emoji: '😄', label: 'Joy'),
                    ACUIReaction(
                      id: 'surprise',
                      emoji: '😮',
                      label: 'Surprise',
                    ),
                    ACUIReaction(id: 'anger', emoji: '😠', label: 'Anger'),
                    ACUIReaction(id: 'sadness', emoji: '😢', label: 'Sadness'),
                    ACUIReaction(id: 'love', emoji: '❤️', label: 'Love'),
                    ACUIReaction(id: 'laugh', emoji: '😂', label: 'Laugh'),
                    ACUIReaction(id: 'think', emoji: '🤔', label: 'Think'),
                    ACUIReaction(id: 'wave', emoji: '👋', label: 'Wave'),
                  ],
                  onReactionSelected: (reaction) {
                    setState(() {
                      _selectedReaction = reaction.label;
                    });
                  },
                ),
                if (_selectedReaction != null) ...[
                  const SizedBox(height: ACUISpacing.md),
                  Text(
                    'Selected: $_selectedReaction',
                    style: TextStyle(
                      fontSize: 14,
                      color: theme.textSecondaryColor,
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.lg),

          // Weather, Fossil, Fruit
          Row(
            children: [
              Expanded(
                child: ACUIWeatherWidget(
                  condition: WeatherCondition.sunny,
                  temperature: 24,
                  location: 'Island',
                ),
              ),
              const SizedBox(width: ACUISpacing.sm),
              ACUIFossilDisplay(name: 'T-Rex Skull', isDonated: true),
              const SizedBox(width: ACUISpacing.sm),
              ACUIFruitCounter(
                fruitType: FruitType.apple,
                count: 12,
                showControls: false,
              ),
            ],
          ),

          const SizedBox(height: ACUISpacing.lg),

          // Message Bottle
          Center(
            child: ACUIMessageBottle(
              message:
                  'Hello from a faraway island! I hope you\'re having a wonderful day.',
              author: 'K.K. Slider',
              isOpened: _bottleOpened,
              onOpen: () {
                setState(() {
                  _bottleOpened = true;
                });
              },
            ),
          ),

          const SizedBox(height: ACUISpacing.lg),

          // Seasonal Banner
          ACUISeasonalBanner(
            season: Season.spring,
            message: 'Cherry blossoms are in full bloom!',
          ),

          const SizedBox(height: ACUISpacing.lg),

          // NookPhone
          Center(
            child: ACUINookPhone(
              apps: const [
                ACUINookPhoneApp(id: 'camera', name: 'Camera', icon: '📷'),
                ACUINookPhoneApp(
                  id: 'nookshop',
                  name: 'Nook Shop',
                  icon: '🏪',
                  badge: 3,
                ),
                ACUINookPhoneApp(id: 'diy', name: 'DIY', icon: '🔨'),
                ACUINookPhoneApp(
                  id: 'critterpedia',
                  name: 'Critterpedia',
                  icon: '🦋',
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.lg),

          // Villager Cards
          ACUICard(
            child: Column(
              children: [
                Text(
                  '🏘️ Villager Cards',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ACUIVillagerCard(
                        name: 'Raymond',
                        personality: VillagerPersonality.smug,
                        species: 'Cat',
                        catchphrase: 'crisp',
                        isFavorite: true,
                      ),
                      const SizedBox(width: ACUISpacing.sm),
                      ACUIVillagerCard(
                        name: 'Isabelle',
                        personality: VillagerPersonality.normal,
                        species: 'Dog',
                        catchphrase: 'what can I do for you?',
                      ),
                      const SizedBox(width: ACUISpacing.sm),
                      ACUIVillagerCard(
                        name: 'Marshal',
                        personality: VillagerPersonality.smug,
                        species: 'Squirrel',
                        catchphrase: 'sulky',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.lg),

          // Progress Trackers
          ACUICard(
            child: Column(
              children: [
                Text(
                  '📊 Progress Trackers',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: ACUISpacing.md),
                ACUIProgressTracker(
                  title: 'Museum Donations',
                  current: 42,
                  total: 80,
                  icon: '🦋',
                ),
                const SizedBox(height: ACUISpacing.sm),
                ACUIProgressTracker(
                  title: 'Fish Encyclopedia',
                  current: 67,
                  total: 80,
                  icon: '🐟',
                  color: theme.infoColor,
                ),
              ],
            ),
          ),

          const SizedBox(height: ACUISpacing.lg),

          // Achievement Badge
          ACUIAchievementBadge(
            title: 'Bell Saver',
            description: 'Save 100,000 bells in your bank account',
            tier: AchievementTier.gold,
            progress: 75000,
            maxProgress: 100000,
            isUnlocked: false,
            reward: 500,
          ),
        ],
      ),
    );
  }
}
