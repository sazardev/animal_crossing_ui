import 'package:animal_crossing_ui/animal_crossing_ui.dart';
import 'package:animal_crossing_ui/src/widgets/common/acui_svg_icon.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/visual_gallery_helpers.dart';

void main() {
  setUpAll(loadAuditFonts);

  visualTest('controls', (tester) async {
    await shoot(
      tester,
      'controls',
      Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            section(
              'Switches',
              Wrap(
                spacing: 20,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  ACUISwitch(value: false, onChanged: (_) {}),
                  ACUISwitch(value: true, onChanged: (_) {}),
                  const ACUISwitch(value: false, onChanged: null),
                  const ACUISwitch(value: true, onChanged: null),
                  ACUISwitch(
                    value: false,
                    onChanged: (_) {},
                    width: 38,
                    height: 20,
                  ),
                  ACUISwitch(
                    value: true,
                    onChanged: (_) {},
                    width: 38,
                    height: 20,
                  ),
                  ACUISwitch(
                    value: true,
                    onChanged: (_) {},
                    activeText: 'ON',
                    inactiveText: 'OFF',
                  ),
                  ACUISwitch(
                    value: false,
                    onChanged: (_) {},
                    activeText: 'ON',
                    inactiveText: 'OFF',
                  ),
                ],
              ),
            ),
            section(
              'Checkboxes',
              Wrap(
                spacing: 20,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  ACUICheckbox(
                    value: false,
                    onChanged: (_) {},
                    label: const Text('Unchecked'),
                  ),
                  ACUICheckbox(
                    value: true,
                    onChanged: (_) {},
                    label: const Text('Checked'),
                  ),
                  const ACUICheckbox(
                    value: false,
                    onChanged: null,
                    label: Text('Disabled off'),
                  ),
                  const ACUICheckbox(
                    value: true,
                    onChanged: null,
                    label: Text('Disabled on'),
                  ),
                  ACUICheckbox(value: false, onChanged: (_) {}, size: 18),
                  ACUICheckbox(value: true, onChanged: (_) {}, size: 18),
                  ACUICheckbox(value: true, onChanged: (_) {}, size: 28),
                ],
              ),
            ),
            section(
              'Radios',
              Wrap(
                spacing: 20,
                runSpacing: 12,
                children: [
                  ACUIRadio<int>(
                    value: 1,
                    groupValue: 1,
                    onChanged: (_) {},
                    label: const Text('One'),
                  ),
                  ACUIRadio<int>(
                    value: 2,
                    groupValue: 1,
                    onChanged: (_) {},
                    label: const Text('Two'),
                  ),
                  const ACUIRadio<int>(
                    value: 1,
                    groupValue: null,
                    onChanged: null,
                    label: Text('Disabled'),
                  ),
                ],
              ),
            ),
            section(
              'Slider',
              SizedBox(
                width: 420,
                child: Column(
                  children: [
                    ACUISlider(value: 0.35, onChanged: (_) {}),
                    const SizedBox(height: 8),
                    ACUISlider(
                      value: 0.65,
                      onChanged: (_) {},
                      activeColor: ACUIColors.warning,
                    ),
                  ],
                ),
              ),
            ),
            section(
              'Tags & Chips',
              Wrap(
                spacing: 10,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const ACUITag(label: Text('Neutral')),
                  const ACUITag(
                    label: Text('Mint'),
                    variant: ACUITagVariant.outlined,
                    borderColor: ACUIColors.primary,
                    textColor: ACUIColors.primary,
                  ),
                  const ACUITag(
                    label: Text('Success'),
                    islandColor: ACUIIslandColor.appGreen,
                    variant: ACUITagVariant.solid,
                  ),
                  const ACUITag(
                    label: Text('Warning'),
                    islandColor: ACUIIslandColor.appYellow,
                    variant: ACUITagVariant.dashed,
                  ),
                  const ACUITag(
                    label: Text('Danger'),
                    islandColor: ACUIIslandColor.appRed,
                    variant: ACUITagVariant.solid,
                  ),
                  ACUITag(label: const Text('Removable'), onClose: () {}),
                  const ACUIChip(label: Text('Chip')),
                  ACUIChip(
                    label: const Text('Chip outlined'),
                    variant: ACUITagVariant.outlined,
                    onDeleted: () {},
                  ),
                  const ACUIChip(
                    label: Text('Chip filled'),
                    variant: ACUITagVariant.solid,
                  ),
                ],
              ),
            ),
            section(
              'Badges & Avatars',
              const Wrap(
                spacing: 24,
                runSpacing: 16,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  ACUIBadge(label: '3', child: SizedBox(width: 40, height: 40)),
                  ACUIBadge(
                    label: '99+',
                    child: SizedBox(width: 40, height: 40),
                  ),
                  ACUIBadge(
                    isDot: true,
                    child: SizedBox(width: 40, height: 40),
                  ),
                  ACUIBadge(label: 'NEW', standalone: true),
                  ACUIAvatar(child: Text('A'), radius: 24),
                  ACUIAvatar(
                    child: Text('M'),
                    radius: 24,
                    backgroundColor: Color(0xFFF7CD67),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      size: const Size(900, 720),
    );
  });
  visualTest('inputs', (tester) async {
    final ctrl = TextEditingController(text: 'Hello island');
    await shoot(
      tester,
      'inputs',
      Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            section(
              'Text fields',
              SizedBox(
                width: 360,
                child: Column(
                  children: [
                    const ACUITextField(placeholder: 'Middle placeholder'),
                    const SizedBox(height: 14),
                    const ACUITextField(
                      placeholder: 'Small',
                      size: ACUITextFieldSize.small,
                    ),
                    const SizedBox(height: 14),
                    const ACUITextField(
                      placeholder: 'Large',
                      size: ACUITextFieldSize.large,
                    ),
                    const SizedBox(height: 14),
                    ACUITextField(controller: ctrl, allowClear: true),
                    const SizedBox(height: 14),
                    const ACUITextField(
                      placeholder: 'With shadow',
                      shadow: true,
                    ),
                    const SizedBox(height: 14),
                    const ACUITextField(
                      placeholder: 'Error status',
                      status: ACUITextFieldStatus.error,
                    ),
                    const SizedBox(height: 14),
                    const ACUITextField(
                      placeholder: 'Warning status',
                      status: ACUITextFieldStatus.warning,
                    ),
                    const SizedBox(height: 14),
                    const ACUITextField(
                      placeholder: 'Disabled',
                      enabled: false,
                    ),
                    const SizedBox(height: 14),
                    const ACUITextField(
                      placeholder: 'Prefix',
                      prefix: Icon(IconData(0x1F50D)),
                    ),
                  ],
                ),
              ),
            ),
            section(
              'Search bar',
              SizedBox(
                width: 360,
                child: Column(
                  children: [
                    const ACUISearchBar(placeholder: 'Search the island...'),
                    const SizedBox(height: 12),
                    ACUISearchBar(
                      controller: TextEditingController(text: 'Fossils'),
                    ),
                  ],
                ),
              ),
            ),
            section(
              'Dropdown closed',
              Row(
                children: [
                  ACUIDropdown<String>(
                    value: 'apple',
                    items: const [
                      ACUIDropdownItem(value: 'apple', child: Text('Apple')),
                      ACUIDropdownItem(value: 'pear', child: Text('Pear')),
                    ],
                    onChanged: (_) {},
                  ),
                  const SizedBox(width: 24),
                  ACUIDropdown<String>(
                    value: null,
                    hint: const Text('Choose fruit'),
                    items: const [
                      ACUIDropdownItem(value: 'apple', child: Text('Apple')),
                    ],
                    onChanged: (_) {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      size: const Size(900, 950),
    );
  });

  visualTest('display', (tester) async {
    await shoot(
      tester,
      'display',
      Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            section(
              'Cards',
              const Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  SizedBox(
                    width: 220,
                    child: ACUICard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Standard card',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text('Cream parchment surface with warm brown text.'),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 220,
                    child: ACUICard(
                      variant: ACUICardVariant.dashed,
                      child: Text('Dashed card'),
                    ),
                  ),
                  SizedBox(
                    width: 220,
                    child: ACUICard(
                      variant: ACUICardVariant.pattern,
                      child: Text('Pattern card'),
                    ),
                  ),
                  SizedBox(
                    width: 220,
                    child: ACUICard(
                      islandColor: ACUIIslandColor.appBlue,
                      child: Text('App blue card'),
                    ),
                  ),
                ],
              ),
            ),
            section(
              'Titles',
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ACUITitle('Ribbon Title'),
                  SizedBox(height: 10),
                  ACUITitle('Layer Title', variant: ACUITitleVariant.layer),
                  SizedBox(height: 10),
                  ACUITitle('Tab Title', variant: ACUITitleVariant.tab),
                  SizedBox(height: 10),
                  ACUITitle('Small Title', size: ACUITitleSize.small),
                  SizedBox(height: 10),
                  ACUITitle('Large Title', size: ACUITitleSize.large),
                ],
              ),
            ),
            section(
              'List tiles & expansion',
              SizedBox(
                width: 420,
                child: Column(
                  children: [
                    ACUICard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          ACUIListTile(
                            leading: const ACUIAvatar(
                              child: Text('T'),
                              radius: 18,
                            ),
                            title: const Text('Tom Nook'),
                            subtitle: const Text('Island representative'),
                            trailing: const ACUISvgIcon(
                              ACUISvgIcons.arrowRight,
                              size: 18,
                            ),
                            onTap: () {},
                          ),
                          const ACUIDivider(style: ACUIDividerStyle.thin),
                          ACUIListTile(
                            selected: true,
                            leading: const ACUIAvatar(
                              child: Text('I'),
                              radius: 18,
                            ),
                            title: const Text('Isabelle'),
                            subtitle: const Text('Selected row'),
                            trailing: const ACUISvgIcon(
                              ACUISvgIcons.arrowRight,
                              size: 18,
                            ),
                            onTap: () {},
                          ),
                          const ACUIDivider(style: ACUIDividerStyle.thin),
                          const ACUIListTile(
                            enabled: false,
                            title: Text('Disabled row'),
                            subtitle: Text('Not available'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const ACUIExpansionPanel(
                      title: 'What is this?',
                      subtitle: 'An expansion panel',
                      content: Text('Hidden content shown when expanded.'),
                      initiallyExpanded: true,
                    ),
                  ],
                ),
              ),
            ),
            section(
              'Empty state',
              SizedBox(
                width: 360,
                child: ACUIEmptyState(
                  title: 'Nothing here yet',
                  message: 'Check back tomorrow for new island treasures.',
                  actionLabel: 'Explore',
                  action: () {},
                  bordered: true,
                ),
              ),
            ),
            section(
              'Loading & progress',
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 24,
                    runSpacing: 12,
                    children: [
                      ACUILoadingSpinner(style: ACUILoadingStyle.spinner),
                      ACUILoadingSpinner(style: ACUILoadingStyle.dots),
                      ACUILoadingSpinner(style: ACUILoadingStyle.typing),
                      ACUILoadingSpinner(
                        style: ACUILoadingStyle.fallingLetters,
                      ),
                      ACUILoadingSpinner(style: ACUILoadingStyle.leaf),
                      ACUILoadingSpinner(style: ACUILoadingStyle.bells),
                    ],
                  ),
                  SizedBox(height: 14),
                  SizedBox(
                    width: 360,
                    child: Column(
                      children: [
                        ACUILinearProgress(value: 0.55),
                        SizedBox(height: 10),
                        ACUILinearProgress(
                          value: 0.3,
                          tone: ACUIProgressTone.yellow,
                          showLabel: true,
                        ),
                        SizedBox(height: 10),
                        ACUILinearProgress(
                          value: 0.8,
                          size: ACUIProgressSize.large,
                          tone: ACUIProgressTone.green,
                          showLabel: true,
                        ),
                        SizedBox(height: 10),
                        ACUILinearProgress(
                          value: 1,
                          size: ACUIProgressSize.small,
                          tone: ACUIProgressTone.pink,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 14),
                  Wrap(
                    spacing: 20,
                    children: [
                      ACUIProgressIndicator(value: 0.7),
                      ACUIProgressIndicator(
                        value: 0.3,
                        color: Color(0xFFF5A623),
                      ),
                      ACUIProgressIndicator(),
                    ],
                  ),
                ],
              ),
            ),
            section(
              'Skeleton',
              const SizedBox(
                width: 360,
                child: Column(
                  children: [
                    ACUISkeleton(height: 120),
                    SizedBox(height: 10),
                    ACUISkeletonText(lines: 3),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        ACUISkeleton(width: 44, height: 44, circle: true),
                        SizedBox(width: 12),
                        Expanded(child: ACUISkeletonText(lines: 2)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      size: const Size(900, 2000),
    );
  });

  visualTest('feedback', (tester) async {
    await shoot(
      tester,
      'feedback',
      Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            section(
              'Banners',
              SizedBox(
                width: 460,
                child: Column(
                  children: [
                    const ACUIBanner(
                      type: ACUIBannerType.info,
                      title: 'Island News',
                      message: 'A new villager arrived today!',
                    ),
                    const SizedBox(height: 12),
                    const ACUIBanner(
                      type: ACUIBannerType.success,
                      title: 'Upgrade Complete',
                      message: 'Your house is now bigger.',
                    ),
                    const SizedBox(height: 12),
                    const ACUIBanner(
                      type: ACUIBannerType.warning,
                      title: 'Inventory Almost Full',
                      message: 'Only 2 slots remaining.',
                    ),
                    const SizedBox(height: 12),
                    const ACUIBanner(
                      type: ACUIBannerType.error,
                      title: 'Connection Lost',
                      message: 'Please try again later.',
                      onDismiss: null,
                    ),
                    const SizedBox(height: 12),
                    ACUIBanner(
                      type: ACUIBannerType.info,
                      message: 'Dismissible notice',
                      onDismiss: () {},
                    ),
                  ],
                ),
              ),
            ),
            section(
              'Toast cards',
              const SizedBox(
                width: 460,
                child: Column(
                  children: [
                    ACUIToast(
                      message: 'Island saved',
                      type: ACUIToastType.success,
                      title: 'Success',
                    ),
                    SizedBox(height: 12),
                    ACUIToast(
                      message: 'Something went wrong',
                      type: ACUIToastType.error,
                    ),
                    SizedBox(height: 12),
                    ACUIToast(
                      message: 'Check your pockets',
                      type: ACUIToastType.warning,
                    ),
                    SizedBox(height: 12),
                    ACUIToast(
                      message: 'New recipe available',
                      type: ACUIToastType.info,
                    ),
                  ],
                ),
              ),
            ),
            section(
              'Snackbar',
              const SizedBox(
                height: 80,
                width: 600,
                child: Stack(
                  children: [
                    ACUISnackbar(message: 'Item added to inventory'),
                  ],
                ),
              ),
            ),
            section(
              'Tooltip',
              ACUITooltip(
                message: 'A friendly tooltip bubble',
                child: ACUIButton(
                  onPressed: () {},
                  child: const Text('Hover me'),
                ),
              ),
            ),
          ],
        ),
      ),
      size: const Size(900, 1300),
    );
  });

  visualTest('dialogs', (tester) async {
    await shoot(
      tester,
      'dialogs',
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: ACUIDialog(
                      title: const Text('Island Dialog'),
                      content: const Text(
                        'This is a game-style modal with the organic blob silhouette and warm parchment content.',
                      ),
                      onClose: () {},
                      actions: [
                        ACUIModalButton(label: 'Cancel', onPressed: () {}),
                        ACUIModalButton(
                          label: 'Confirm',
                          primary: true,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                  const Expanded(
                    child: ACUIAlert(
                      title: 'Are you sure?',
                      message: 'This action cannot be undone.',
                      confirmText: 'Confirm',
                      cancelText: 'Cancel',
                      confirmColor: ACUIColors.warning,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Expanded(
                  child: ACUIDialogBox(
                    message: 'Welcome!',
                    character: 'Tom Nook',
                    textSpeed: TextSpeed.fast,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ACUIDialogBox(
                    message: 'Hi there!',
                    character: 'Isabelle',
                    showCursor: false,
                    textSpeed: TextSpeed.fast,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      size: const Size(900, 760),
    );
  });

  visualTest('pickers', (tester) async {
    await shoot(
      tester,
      'pickers',
      Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: ACUIDatePicker(
                initialDate: DateTime(2026, 12, 19),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              ),
            ),
            const Expanded(
              child: ACUITimePicker(
                initialTime: TimeOfDay(hour: 9, minute: 30),
              ),
            ),
          ],
        ),
      ),
      size: const Size(900, 600),
    );
  });

  visualTest('navigation', (tester) async {
    await shoot(
      tester,
      'navigation',
      Column(
        children: [
          const ACUIAppBar(
            leading: Text('←', style: TextStyle(fontSize: 22)),
            title: Text('Island Home'),
            actions: [
              Text('⌕', style: TextStyle(fontSize: 22)),
              Text('≡', style: TextStyle(fontSize: 22)),
            ],
          ),
          Expanded(
            child: Row(
              children: [
                const SizedBox(
                  width: 280,
                  child: ACUIDrawer(
                    header: ACUIDrawerHeader(child: Text('Menu')),
                    sections: [
                      ACUIDrawerSection(
                        title: 'General',
                        items: [
                          ACUIDrawerItem(title: 'Home', isSelected: true),
                          ACUIDrawerItem(
                            title: 'Settings',
                            subtitle: 'Preferences',
                          ),
                          ACUIDrawerItem(title: 'Profile'),
                        ],
                      ),
                    ],
                    footer: Text('v1.0'),
                  ),
                ),
                SizedBox(
                  width: 240,
                  child: ACUINavigationDrawer(
                    header: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'Island',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    footer: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Footer'),
                    ),
                    children: [
                      ACUINavigationDrawerItem(
                        label: 'Home',
                        selected: true,
                        onTap: () {},
                        icon: const ACUISvgIcon(ACUISvgIcons.check, size: 20),
                      ),
                      ACUINavigationDrawerItem(label: 'Explore', onTap: () {}),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ACUITabBar(
                          tabs: const ['Overview', 'Items', 'Villagers'],
                          currentIndex: 0,
                          onTabSelected: (_) {},
                          icons: const [null, null, null],
                        ),
                        const SizedBox(height: 12),
                        ACUITabBar(
                          tabs: const ['One', 'Two', 'Three'],
                          currentIndex: 1,
                          onTabSelected: (_) {},
                          activeShadow: true,
                        ),
                        const SizedBox(height: 16),
                        const ACUITabView(
                          currentIndex: 0,
                          children: [
                            Text('Tab one content'),
                            Text('Tab two content'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          ACUIBottomNavigationBar(
            currentIndex: 1,
            onTap: (_) {},
            items: const [
              ACUIBottomNavigationBarItem(
                icon: ACUISvgIcon(ACUISvgIcons.arrowLeft, size: 22),
                label: 'Home',
              ),
              ACUIBottomNavigationBarItem(
                icon: ACUISvgIcon(ACUISvgIcons.calendar, size: 22),
                label: 'Explore',
              ),
              ACUIBottomNavigationBarItem(
                icon: ACUISvgIcon(ACUISvgIcons.clock, size: 22),
                label: 'Events',
              ),
            ],
          ),
        ],
      ),
      size: const Size(1100, 760),
    );
  });

  visualTest('table', (tester) async {
    await shoot(
      tester,
      'table',
      Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            ACUITable<String>(
              rows: const ['Apple', 'Pear', 'Peach'],
              columns: const [
                ACUITableColumn(key: 'name', label: 'Fruit'),
                ACUITableColumn(key: 'price', label: 'Price'),
              ],
              rowBuilder: (row, col) => col.key == 'name' ? row : '100',
              onRowTap: (_) {},
            ),
            const SizedBox(height: 24),
            ACUIDataTable<String>(
              rows: const [
                'Apple',
                'Pear',
                'Peach',
                'Orange',
                'Cherry',
                'Banana',
                'Grape',
              ],
              columns: const [
                ACUITableColumn(key: 'name', label: 'Name'),
                ACUITableColumn(key: 'price', label: 'Price'),
              ],
              rowBuilder: (row, col) => col.key == 'name' ? row : '100',
              onRowTap: (_) {},
              pageSize: 5,
              selectable: true,
            ),
          ],
        ),
      ),
      size: const Size(900, 760),
    );
  });

  visualTest('game', (tester) async {
    await shoot(
      tester,
      'game',
      Padding(
        padding: const EdgeInsets.all(24),
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: [
            const ACUIBellCounter(amount: 12345, animated: false),
            ACUIFruitCounter(
              fruitType: FruitType.apple,
              count: 12,
              onIncrement: () {},
              onDecrement: () {},
            ),
            const ACUIStarRating(rating: 3.5, allowHalfStars: true),
            const ACUISeasonalBanner(
              season: Season.autumn,
              message: 'Autumn is here!',
            ),
            const ACUICatalogCard(
              name: 'Wooden Chair',
              price: 1200,
              category: 'Furniture',
            ),
            const ACUIFossilDisplay(name: 'T-Rex Skull', isDonated: true),
            const ACUIMessageBottle(
              message: 'A message from a faraway island.',
              author: 'Mystery',
            ),
            const ACUIProgressTracker(
              title: 'Museum Collection',
              current: 42,
              total: 60,
            ),
            const ACUIVillagerCard(
              name: 'Isabelle',
              personality: VillagerPersonality.normal,
              species: 'Dog',
              catchphrase: 'Oh my!',
            ),
            const ACUIAchievementBadge(
              title: 'Bell Saver',
              description: 'Save 10,000 bells',
              tier: AchievementTier.gold,
              isUnlocked: true,
              progress: 3,
              maxProgress: 5,
            ),
            const ACUIWeatherWidget(
              condition: WeatherCondition.sunny,
              temperature: 24,
              location: 'Island',
            ),
            const ACUIInventoryGrid(
              items: [
                ACUIInventoryItem(id: '1', name: 'Apple', quantity: 3),
                ACUIInventoryItem(id: '2', name: 'Fossil', quantity: 1),
                null,
                ACUIInventoryItem(id: '3', name: 'Rod', quantity: 1),
                null,
              ],
              columns: 5,
            ),
            const ACUIReactionWheel(
              reactions: [
                ACUIReaction(id: '1', emoji: 'A', label: 'Happy'),
                ACUIReaction(id: '2', emoji: 'B', label: 'Sad'),
                ACUIReaction(id: '3', emoji: 'C', label: 'Wow'),
                ACUIReaction(id: '4', emoji: 'D', label: 'Love'),
              ],
              size: 200,
              centerSize: 60,
            ),
            const ACUINookPhone(
              apps: [
                ACUINookPhoneApp(id: '1', name: 'Map', icon: 'M'),
                ACUINookPhoneApp(id: '2', name: 'Camera', icon: 'C'),
                ACUINookPhoneApp(id: '3', name: 'DIY', icon: 'D'),
              ],
            ),
          ],
        ),
      ),
      size: const Size(1000, 2000),
    );
  });

  visualTest('button states & focus', (tester) async {
    await shoot(
      tester,
      'button_states',
      Padding(
        padding: const EdgeInsets.all(24),
        child: Wrap(
          spacing: 16,
          runSpacing: 20,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ACUIButton(
              loading: true,
              onPressed: () {},
              child: const Text('Loading'),
            ),
            ACUIButton(
              danger: true,
              loading: true,
              onPressed: () {},
              child: const Text('Deleting'),
            ),
            ACUIButton(
              disabled: true,
              onPressed: () {},
              child: const Text('Disabled'),
            ),
            ACUIButton(
              ghost: true,
              onPressed: () {},
              child: const Text('Ghost'),
            ),
            ACUIButton(
              onPressed: () {},
              icon: const ACUISvgIcon(ACUISvgIcons.check, size: 16),
              child: const Text('With icon'),
            ),
            ACUIButton(
              danger: true,
              onPressed: () {},
              icon: const ACUISvgIcon(ACUISvgIcons.close, size: 16),
              child: const Text('Remove'),
            ),
          ],
        ),
      ),
      size: const Size(820, 260),
    );
  });

  visualTest('dropdown open', (tester) async {
    await shoot(
      tester,
      'dropdown_open',
      Padding(
        padding: const EdgeInsets.all(40),
        child: Align(
          alignment: Alignment.topLeft,
          child: ACUIDropdown<String>(
            value: 'apple',
            items: const [
              ACUIDropdownItem(value: 'apple', child: Text('Apple')),
              ACUIDropdownItem(value: 'pear', child: Text('Pear')),
              ACUIDropdownItem(value: 'peach', child: Text('Peach')),
            ],
            onChanged: (_) {},
          ),
        ),
      ),
      size: const Size(600, 440),
      act: (tester) async {
        await tester.tap(find.text('Apple'));
        await tester.pump(const Duration(milliseconds: 300));
      },
    );
  });

  visualTest('tooltip visible', (tester) async {
    await shoot(
      tester,
      'tooltip_visible',
      Center(
        child: ACUITooltip(
          message: 'A warm island tooltip',
          waitDuration: Duration.zero,
          child: ACUIButton(onPressed: () {}, child: const Text('Hover me')),
        ),
      ),
      size: const Size(600, 300),
      act: (tester) async {
        final gesture = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
        );
        await gesture.addPointer(location: Offset.zero);
        addTearDown(gesture.removePointer);
        await gesture.moveTo(tester.getCenter(find.text('Hover me')));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 80));
      },
    );
  });

  visualTest('themes & scaffold', (tester) async {
    final autumn = ACUIThemePresets.autumn();
    await shoot(
      tester,
      'theme_autumn',
      Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 16,
              runSpacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ACUIButton(onPressed: () {}, child: const Text('Primary')),
                ACUIButton(
                  onPressed: () {},
                  variant: ACUIButtonVariant.secondary,
                  child: const Text('Secondary'),
                ),
                ACUIButton(
                  onPressed: () {},
                  danger: true,
                  child: const Text('Danger'),
                ),
                ACUISwitch(value: true, onChanged: (_) {}),
                ACUISwitch(value: false, onChanged: (_) {}),
                ACUICheckbox(value: true, onChanged: (_) {}),
                ACUIRadio<int>(value: 1, groupValue: 1, onChanged: (_) {}),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 360,
              child: Column(
                children: [
                  const ACUITextField(placeholder: 'Input text'),
                  const SizedBox(height: 12),
                  ACUITextField(
                    placeholder: 'Elevated',
                    shadow: true,
                    controller: TextEditingController(text: 'Hello autumn'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 420,
              child: ACUITabBar(
                tabs: const ['One', 'Two'],
                currentIndex: 0,
                onTabSelected: (_) {},
              ),
            ),
            const SizedBox(height: 20),
            const ACUILinearProgress(value: 0.6, showLabel: true),
          ],
        ),
      ),
      theme: autumn,
      size: const Size(760, 560),
    );
  });

  visualTest('scaffold simple', (tester) async {
    await shoot(
      tester,
      'scaffold_simple',
      const ACUIScaffold(
        type: ACUIScaffoldType.simple,
        title: 'Island Home',
        child: Center(child: Text('Welcome to your island')),
      ),
      size: const Size(700, 420),
    );
  });
}

// ---- extended galleries ----
void registerMore() {}
