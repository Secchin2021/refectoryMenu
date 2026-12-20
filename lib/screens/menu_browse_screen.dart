import 'package:flutter/material.dart';
import '../data/menu_data.dart';
import '../models/menu_models.dart';
import '../theme/app_theme.dart';
import '../widgets/category_drawer.dart';
import '../widgets/menu_item_tile.dart';
import '../widgets/mobile_shell.dart';
import 'menu_search_screen.dart';

/// Screen 01: Responsive full refectory menu browse view matching Figma node 200:3596.
class MenuBrowseScreen extends StatefulWidget {
  const MenuBrowseScreen({super.key});

  @override
  State<MenuBrowseScreen> createState() => _MenuBrowseScreenState();
}

class _MenuBrowseScreenState extends State<MenuBrowseScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _topKey = GlobalKey();
  final Map<String, GlobalKey> _floorKeys = {
    for (final section in refectoryMenuSections) section.id: GlobalKey(),
  };
  final Map<String, GlobalKey> _categoryKeys = {
    for (final section in refectoryMenuSections)
      for (final category in section.categories) category.id: GlobalKey(),
  };

  bool _isDrawerOpen = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToKey(GlobalKey? key) {
    if (key?.currentContext == null) return;
    Scrollable.ensureVisible(
      key!.currentContext!,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
      alignment: 0.0,
    );
  }

  void _openSearch() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const MenuSearchScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          MobileWebShell(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final isWide = width >= 840;
                final horizontalPadding = width >= 640 ? 24.0 : 16.0;

                return Column(
                  children: [
                    _SearchEntryBar(
                      horizontalPadding: horizontalPadding,
                      onOpenDrawer: () => setState(() => _isDrawerOpen = true),
                      onOpenSearch: _openSearch,
                    ),
                    _MenuAppBar(
                      horizontalPadding: horizontalPadding,
                      onBackTap: () => _scrollToKey(_topKey),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          8,
                          horizontalPadding,
                          40,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (isWide)
                              Row(
                                key: _topKey,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 6,
                                    child: _MenuIntro(
                                      onSelectFloor: (floorId) =>
                                          _scrollToKey(_floorKeys[floorId]),
                                    ),
                                  ),
                                  const SizedBox(width: 24),
                                  const Expanded(
                                    flex: 5,
                                    child: _PricingNoticeCard(),
                                  ),
                                ],
                              )
                            else ...[
                              _MenuIntro(
                                key: _topKey,
                                onSelectFloor: (floorId) =>
                                    _scrollToKey(_floorKeys[floorId]),
                              ),
                              const SizedBox(height: 28),
                              const _PricingNoticeCard(),
                            ],
                            for (final section in refectoryMenuSections) ...[
                              const SizedBox(height: 32),
                              _FloorSectionBlock(
                                key: _floorKeys[section.id],
                                section: section,
                                categoryKeys: _categoryKeys,
                              ),
                            ],
                            const SizedBox(height: 32),
                            const _SourceNoteCard(),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          if (_isDrawerOpen)
            CategoryDrawerOverlay(
              sections: refectoryMenuSections,
              onClose: () => setState(() => _isDrawerOpen = false),
              onScrollToTop: () {
                setState(() => _isDrawerOpen = false);
                _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeOutCubic,
                );
              },
              onSelectCategory: (categoryId) {
                setState(() => _isDrawerOpen = false);
                _scrollToKey(_categoryKeys[categoryId]);
              },
            ),
        ],
      ),
    );
  }
}

class _SearchEntryBar extends StatelessWidget {
  const _SearchEntryBar({
    required this.horizontalPadding,
    required this.onOpenDrawer,
    required this.onOpenSearch,
  });

  final double horizontalPadding;
  final VoidCallback onOpenDrawer;
  final VoidCallback onOpenSearch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(horizontalPadding, 12, horizontalPadding, 4),
      child: Material(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(28),
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onOpenSearch,
          child: SizedBox(
            height: 56,
            child: Row(
              children: [
                const SizedBox(width: 4),
                IconButton(
                  icon: const Icon(Icons.menu, color: AppColors.onSurface),
                  tooltip: 'カテゴリへ移動',
                  onPressed: onOpenDrawer,
                ),
                const Expanded(
                  child: Text(
                    '料理名を検索',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: AppColors.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuAppBar extends StatelessWidget {
  const _MenuAppBar({
    required this.horizontalPadding,
    required this.onBackTap,
  });

  final double horizontalPadding;
  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: (horizontalPadding - 12).clamp(4.0, 24.0),
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
              onPressed: onBackTap,
            ),
            const SizedBox(width: 4),
            const Text(
              '食堂メニュー',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w400,
                color: AppColors.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuIntro extends StatelessWidget {
  const _MenuIntro({
    super.key,
    required this.onSelectFloor,
  });

  final ValueChanged<String> onSelectFloor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'CAMPUS DINING',
          style: TextStyle(
            fontSize: 11,
            height: 17 / 11,
            fontWeight: FontWeight.w500,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          '今日のごはんを、\nここから。',
          style: TextStyle(
            fontSize: 28,
            height: 43 / 28,
            fontWeight: FontWeight.w500,
            color: AppColors.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          '2階軽食・1階食堂のメニューをご案内します。',
          style: TextStyle(
            fontSize: 13,
            height: 20 / 13,
            fontWeight: FontWeight.w400,
            color: AppColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _FloorQuickLinkButton(
              label: '2F 軽食',
              minWidth: 108,
              onTap: () => onSelectFloor('floor_2f'),
            ),
            _FloorQuickLinkButton(
              label: '1F 食堂',
              minWidth: 108,
              onTap: () => onSelectFloor('floor_1f'),
            ),
            _FloorQuickLinkButton(
              label: '惣菜・サラダ',
              minWidth: 140,
              onTap: () => onSelectFloor('floor_sides'),
            ),
          ],
        ),
      ],
    );
  }
}

class _FloorQuickLinkButton extends StatelessWidget {
  const _FloorQuickLinkButton({
    required this.label,
    required this.onTap,
    this.minWidth = 108,
  });

  final String label;
  final VoidCallback onTap;
  final double minWidth;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: minWidth),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                height: 19 / 12,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PricingNoticeCard extends StatelessWidget {
  const _PricingNoticeCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '価格・掲載情報について',
            style: TextStyle(
              fontSize: 13,
              height: 20 / 13,
              fontWeight: FontWeight.w500,
              color: AppColors.onSurface,
            ),
          ),
          SizedBox(height: 6),
          Text(
            '価格は税込・組合員価格です。一般価格は記載のある商品のみ併記しています。',
            style: TextStyle(
              fontSize: 12,
              height: 19 / 12,
              fontWeight: FontWeight.w400,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 6),
          Text(
            '同名で価格が異なる商品は、資料の記載ごとに掲載しています。未記載の価格・栄養・アレルギー情報は補完していません。',
            style: TextStyle(
              fontSize: 12,
              height: 19 / 12,
              fontWeight: FontWeight.w400,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _FloorSectionBlock extends StatelessWidget {
  const _FloorSectionBlock({
    super.key,
    required this.section,
    required this.categoryKeys,
  });

  final FloorSection section;
  final Map<String, GlobalKey> categoryKeys;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 780;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isWide && section.hoursLines != null)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: _FloorTitleRow(section: section)),
                  const SizedBox(width: 24),
                  SizedBox(
                    width: 360,
                    child: _OpeningHoursCard(hoursLines: section.hoursLines!),
                  ),
                ],
              )
            else ...[
              _FloorTitleRow(section: section),
              if (section.hoursLines != null) ...[
                const SizedBox(height: 12),
                _OpeningHoursCard(hoursLines: section.hoursLines!),
              ],
            ],
            if (section.missingPriceNotice != null) ...[
              const SizedBox(height: 20),
              Text(
                section.missingPriceNotice!,
                style: const TextStyle(
                  fontSize: 12,
                  height: 19 / 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
            for (final category in section.categories) ...[
              const SizedBox(height: 24),
              _MenuCategoryBlock(
                key: categoryKeys[category.id],
                category: category,
              ),
            ],
          ],
        );
      },
    );
  }
}

class _FloorTitleRow extends StatelessWidget {
  const _FloorTitleRow({required this.section});

  final FloorSection section;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 64,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Text(
            section.badge,
            style: const TextStyle(
              fontSize: 24,
              height: 37 / 24,
              fontWeight: FontWeight.w500,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            section.title,
            style: const TextStyle(
              fontSize: 22,
              height: 34 / 22,
              fontWeight: FontWeight.w500,
              color: AppColors.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}

class _OpeningHoursCard extends StatelessWidget {
  const _OpeningHoursCard({required this.hoursLines});

  final List<String> hoursLines;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '営業時間（授業期間）',
            style: TextStyle(
              fontSize: 12,
              height: 19 / 12,
              fontWeight: FontWeight.w500,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 4),
          for (final line in hoursLines)
            Text(
              line,
              style: const TextStyle(
                fontSize: 13,
                height: 20 / 13,
                fontWeight: FontWeight.w400,
                color: AppColors.onSurface,
              ),
            ),
        ],
      ),
    );
  }
}

class _MenuCategoryBlock extends StatelessWidget {
  const _MenuCategoryBlock({
    super.key,
    required this.category,
  });

  final MenuCategory category;

  @override
  Widget build(BuildContext context) {
    final isSideBarCategory =
        category.items.isNotEmpty && category.items.first.isSideBarItem;

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        final int columns;
        if (isSideBarCategory) {
          columns = maxWidth >= 960
              ? 3
              : maxWidth >= 600
                  ? 2
                  : 1;
        } else {
          columns = maxWidth >= 680 ? 2 : 1;
        }

        const spacing = 16.0;
        final itemWidth = (maxWidth - spacing * (columns - 1)) / columns;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (category.headerImageAsset != null)
              _CategoryHeaderWithPhoto(
                title: category.title,
                itemCount: category.items.length,
                imageAsset: category.headerImageAsset!,
              )
            else
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        category.title,
                        style: const TextStyle(
                          fontSize: 20,
                          height: 31 / 20,
                          fontWeight: FontWeight.w500,
                          color: AppColors.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${category.items.length}品',
                      style: const TextStyle(
                        fontSize: 12,
                        height: 19 / 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            if (columns == 1 && !isSideBarCategory)
              Column(
                children: [
                  for (final item in category.items) MenuItemTile(item: item),
                ],
              )
            else
              Wrap(
                spacing: spacing,
                runSpacing: isSideBarCategory ? 8 : 4,
                children: [
                  for (final item in category.items)
                    SizedBox(
                      width: itemWidth,
                      child: MenuItemTile(item: item),
                    ),
                ],
              ),
          ],
        );
      },
    );
  }
}

class _CategoryHeaderWithPhoto extends StatelessWidget {
  const _CategoryHeaderWithPhoto({
    required this.title,
    required this.itemCount,
    required this.imageAsset,
  });

  final String title;
  final int itemCount;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            imageAsset,
            fit: BoxFit.cover,
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                stops: [0.0, 0.36, 0.60, 1.0],
                colors: [
                  Color(0xFFFEF7FF),
                  Color(0xF7FEF7FF),
                  Color(0x66FEF7FF),
                  Color(0x05FEF7FF),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    height: 31 / 20,
                    fontWeight: FontWeight.w500,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '$itemCount品',
                  style: const TextStyle(
                    fontSize: 12,
                    height: 19 / 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SourceNoteCard extends StatelessWidget {
  const _SourceNoteCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '掲載資料：メニュー表',
            style: TextStyle(
              fontSize: 12,
              height: 19 / 12,
              fontWeight: FontWeight.w500,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 6),
          Text(
            '価格や内容が複数記載されている商品は、資料内の区分を保って掲載しています。',
            style: TextStyle(
              fontSize: 12,
              height: 19 / 12,
              fontWeight: FontWeight.w400,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
