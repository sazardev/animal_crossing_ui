import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../storybook_canvas.dart';
import '../../storybook_icons.dart';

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
            child: _FossilDisplayPlayground(
              name: name,
              donated: donated,
              size: size,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              children: [
                for (final size in const [80.0, 100.0, 130.0])
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ACUIFossilDisplay(
                            name: 'T-Rex Skull',
                            isDonated: true,
                            size: size,
                            onTap: () {},
                          ),
                          const SizedBox(width: 12),
                          ACUIFossilDisplay(
                            name: 'Ammonite',
                            isDonated: false,
                            size: size,
                            onTap: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      StoryCaption('${size.round()} px'),
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _FossilDisplayPlayground extends StatefulWidget {
  const _FossilDisplayPlayground({
    required this.name,
    required this.donated,
    required this.size,
  });

  final String name;
  final bool donated;
  final double size;

  @override
  State<_FossilDisplayPlayground> createState() =>
      _FossilDisplayPlaygroundState();
}

class _FossilDisplayPlaygroundState extends State<_FossilDisplayPlayground> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIFossilDisplay(
          name: widget.name.isEmpty ? 'Fossil' : widget.name,
          isDonated: widget.donated,
          size: widget.size,
          onTap: () => setState(() => _taps++),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          '${widget.donated ? 'Donated' : 'Not donated'} · '
          'size ${widget.size.round()} px · taps: $_taps',
        ),
      ],
    );
  }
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
      WidgetbookUseCase(
        name: 'Gallery',
        builder: (context) {
          return StoryCanvas(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                for (final fruit in FruitType.values)
                  ACUIFruitCounter(
                    fruitType: fruit,
                    count: fruit.index + 1,
                    onIncrement: () {},
                    onDecrement: () {},
                  ),
                const ACUIFruitCounter(
                  fruitType: FruitType.apple,
                  count: 0,
                  showControls: false,
                ),
              ],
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
            max: 9900,
            divisions: 99,
          );
          final isOwned = context.knobs.boolean(
            label: 'Owned',
            initialValue: true,
          );
          return StoryCanvas(
            child: _CatalogCardPlayground(
              name: name,
              category: category,
              price: price,
              isOwned: isOwned,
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
                ACUICatalogCard(
                  name: 'Wooden Chair',
                  category: 'Furniture',
                  price: 1200,
                  isOwned: true,
                  onTap: () {},
                ),
                ACUICatalogCard(
                  name: 'Apple',
                  category: 'Fruit',
                  price: 100,
                  isOwned: false,
                  onTap: () {},
                ),
                ACUICatalogCard(
                  name: 'Mystery Fossil',
                  price: 0,
                  image: const Center(
                    child: ACUIIcon(StoryIcons.star, size: 36),
                  ),
                  onTap: () {},
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}

class _CatalogCardPlayground extends StatefulWidget {
  const _CatalogCardPlayground({
    required this.name,
    required this.category,
    required this.price,
    required this.isOwned,
  });

  final String name;
  final String category;
  final int price;
  final bool isOwned;

  @override
  State<_CatalogCardPlayground> createState() => _CatalogCardPlaygroundState();
}

class _CatalogCardPlaygroundState extends State<_CatalogCardPlayground> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUICatalogCard(
          name: widget.name.isEmpty ? 'Item' : widget.name,
          category: widget.category.isEmpty ? null : widget.category,
          price: widget.price,
          isOwned: widget.isOwned,
          onTap: () => setState(() => _taps++),
        ),
        const SizedBox(height: 16),
        StoryCaption(
          '${widget.isOwned ? 'Owned' : 'Not owned'} · '
          '${widget.price} Bells · taps: $_taps',
        ),
      ],
    );
  }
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
      WidgetbookUseCase(
        name: 'States',
        builder: (context) {
          return StoryCanvas(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                StorySection(
                  label: 'UNOPENED',
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: ACUIMessageBottle(
                      message: 'Meet me by the pier at sunset for a song.',
                      author: 'K.K.',
                      onOpen: () {},
                    ),
                  ),
                ),
                StorySection(
                  label: 'OPENED · WITH AUTHOR',
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: ACUIMessageBottle(
                      message: 'Meet me by the pier at sunset for a song.',
                      author: 'K.K.',
                      isOpened: true,
                    ),
                  ),
                ),
                StorySection(
                  label: 'OPENED · NO AUTHOR',
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: ACUIMessageBottle(
                      message: 'The tide brings a quiet hello.',
                      isOpened: true,
                    ),
                  ),
                ),
              ],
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
  int _opens = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ACUIMessageBottle(
          message: widget.message,
          author: widget.author,
          isOpened: _opened,
          onOpen: () => setState(() {
            _opened = true;
            _opens++;
          }),
        ),
        const SizedBox(height: 16),
        if (_opened) ...[
          ACUIButton(
            variant: ACUIButtonVariant.secondary,
            size: ACUIButtonSize.small,
            onPressed: () => setState(() => _opened = false),
            child: const Text('Reset bottle'),
          ),
          const SizedBox(height: 12),
        ],
        StoryCaption(
          _opened
              ? 'Opened · opens: $_opens'
              : 'Unopened · tap the bottle to open it',
        ),
      ],
    );
  }
}
