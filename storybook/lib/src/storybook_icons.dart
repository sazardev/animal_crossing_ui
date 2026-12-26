import 'package:flutter/widgets.dart';

/// Material icon font glyphs used only by storybook previews.
///
/// The storybook does not import `material.dart`; these [IconData] constants
/// reuse the icon font bundled by the Flutter workbench so [ACUIIcon] and
/// icon-accepting props can be demonstrated with real glyphs.
abstract final class StoryIcons {
  static const IconData add = IconData(0xe047, fontFamily: 'MaterialIcons');
  static const IconData calendar = IconData(
    0xe122,
    fontFamily: 'MaterialIcons',
  );
  static const IconData check = IconData(0xe156, fontFamily: 'MaterialIcons');
  static const IconData close = IconData(0xe16a, fontFamily: 'MaterialIcons');
  static const IconData delete = IconData(0xe1b9, fontFamily: 'MaterialIcons');
  static const IconData edit = IconData(0xe21a, fontFamily: 'MaterialIcons');
  static const IconData favorite = IconData(
    0xe25b,
    fontFamily: 'MaterialIcons',
  );
  static const IconData home = IconData(0xe318, fontFamily: 'MaterialIcons');
  static const IconData menu = IconData(0xe3dc, fontFamily: 'MaterialIcons');
  static const IconData notifications = IconData(
    0xe44f,
    fontFamily: 'MaterialIcons',
  );
  static const IconData refresh = IconData(0xe514, fontFamily: 'MaterialIcons');
  static const IconData schedule = IconData(
    0xe556,
    fontFamily: 'MaterialIcons',
  );
  static const IconData search = IconData(0xe567, fontFamily: 'MaterialIcons');
  static const IconData settings = IconData(
    0xe57f,
    fontFamily: 'MaterialIcons',
  );
  static const IconData star = IconData(0xe5f9, fontFamily: 'MaterialIcons');

  static const Map<String, IconData> named = {
    'Add': add,
    'Calendar': calendar,
    'Check': check,
    'Close': close,
    'Delete': delete,
    'Edit': edit,
    'Favorite': favorite,
    'Home': home,
    'Menu': menu,
    'Notifications': notifications,
    'Refresh': refresh,
    'Schedule': schedule,
    'Search': search,
    'Settings': settings,
    'Star': star,
  };
}
