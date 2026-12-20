import 'package:flutter/material.dart';
import '../data/menu_data.dart';
import '../theme/app_theme.dart';
import '../widgets/menu_item_tile.dart';
import '../widgets/mobile_shell.dart';

/// Screen 03: Responsive search results with highlighted substring matches matching Figma node 205:485.
class MenuSearchResultsScreen extends StatelessWidget {
  const MenuSearchResultsScreen({
    super.key,
    required this.query,
  });

  final String query;

  @override
  Widget build(BuildContext context) {
    final results = searchMenuItems(query);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: MobileWebShell(
        maxContentWidth: 960,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final horizontalPadding = width >= 640 ? 24.0 : 16.0;
            final contentWidth = width - horizontalPadding * 2;
            final columns = contentWidth >= 680 ? 2 : 1;
            const spacing = 16.0;
            final itemWidth =
                (contentWidth - spacing * (columns - 1)) / columns;

            return Column(
              children: [
                SizedBox(
                  height: 64,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: (horizontalPadding - 12).clamp(4.0, 24.0),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                            color: AppColors.onSurface,
                          ),
                          onPressed: () {
                            Navigator.of(context)
                                .popUntil((route) => route.isFirst);
                          },
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'メニュー検索',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w400,
                            color: AppColors.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 8,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            query,
                            style: const TextStyle(
                              fontSize: 16,
                              height: 26 / 16,
                              fontWeight: FontWeight.w400,
                              color: AppColors.onSurface,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 56,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => Navigator.of(context).pop(),
                            child: const Text(
                              'クリア',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                height: 21 / 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      20,
                      horizontalPadding,
                      28,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '「$query」の検索結果',
                          style: const TextStyle(
                            fontSize: 22,
                            height: 35 / 22,
                            fontWeight: FontWeight.w500,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          '${results.length}件見つかりました。一致部分を枠で強調しています。',
                          style: const TextStyle(
                            fontSize: 13,
                            height: 21 / 13,
                            fontWeight: FontWeight.w400,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (results.isEmpty)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHigh,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Text(
                              '該当するメニューが見つかりませんでした。別のキーワードでお試しください。',
                              style: TextStyle(
                                fontSize: 13,
                                height: 21 / 13,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          )
                        else if (columns == 1)
                          Column(
                            children: [
                              for (final entry in results)
                                MenuItemTile(
                                  item: entry.item,
                                  floorAndCategoryLabel:
                                      '${entry.floorTitle} ／ ${entry.categoryTitle}',
                                  highlightQuery: query,
                                ),
                            ],
                          )
                        else
                          Wrap(
                            spacing: spacing,
                            runSpacing: 4,
                            children: [
                              for (final entry in results)
                                SizedBox(
                                  width: itemWidth,
                                  child: MenuItemTile(
                                    item: entry.item,
                                    floorAndCategoryLabel:
                                        '${entry.floorTitle} ／ ${entry.categoryTitle}',
                                    highlightQuery: query,
                                  ),
                                ),
                            ],
                          ),
                        const SizedBox(height: 20),
                        const Text(
                          '同名・異価格の商品も、資料の記載ごとに表示しています。',
                          style: TextStyle(
                            fontSize: 12,
                            height: 19 / 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
