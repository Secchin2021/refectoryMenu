/// Data models for campus refectory menu sections, categories, and items.
class MenuItem {
  const MenuItem({
    required this.name,
    this.number,
    this.memberPrice,
    this.generalPrice,
    this.note,
    this.sourceLabel,
    this.nutrition,
    this.allergens,
    this.isSideBarItem = false,
  });

  final String? number;
  final String name;
  final String? memberPrice;
  final String? generalPrice;
  final String? note;
  final String? sourceLabel;
  final String? nutrition;
  final String? allergens;
  final bool isSideBarItem;
}

class MenuCategory {
  const MenuCategory({
    required this.id,
    required this.title,
    required this.drawerLabel,
    required this.items,
    this.headerImageAsset,
  });

  final String id;
  final String title;
  final String drawerLabel;
  final List<MenuItem> items;
  final String? headerImageAsset;
}

class FloorSection {
  const FloorSection({
    required this.id,
    required this.badge,
    required this.title,
    required this.drawerTitle,
    required this.categories,
    this.hoursLines,
    this.missingPriceNotice,
  });

  final String id;
  final String badge;
  final String title;
  final String drawerTitle;
  final List<String>? hoursLines;
  final String? missingPriceNotice;
  final List<MenuCategory> categories;
}

class SearchResultEntry {
  const SearchResultEntry({
    required this.floorTitle,
    required this.categoryTitle,
    required this.item,
  });

  final String floorTitle;
  final String categoryTitle;
  final MenuItem item;
}
