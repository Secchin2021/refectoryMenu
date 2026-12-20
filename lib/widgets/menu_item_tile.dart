import 'package:flutter/material.dart';
import '../models/menu_models.dart';
import '../theme/app_theme.dart';

/// Displays a single menu item in either the full menu list or search results.
class MenuItemTile extends StatelessWidget {
  const MenuItemTile({
    super.key,
    required this.item,
    this.floorAndCategoryLabel,
    this.highlightQuery,
  });

  final MenuItem item;
  final String? floorAndCategoryLabel;
  final String? highlightQuery;

  @override
  Widget build(BuildContext context) {
    if (item.isSideBarItem && highlightQuery == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          item.name,
          style: const TextStyle(
            fontSize: 14,
            height: 22 / 14,
            fontWeight: FontWeight.w400,
            color: AppColors.onSurface,
          ),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(
                  item.number ?? '—',
                  style: const TextStyle(
                    fontSize: 16,
                    height: 25 / 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (floorAndCategoryLabel != null) ...[
                      Text(
                        floorAndCategoryLabel!,
                        style: const TextStyle(
                          fontSize: 11,
                          height: 18 / 11,
                          fontWeight: FontWeight.w400,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                    _buildItemName(),
                    if (item.memberPrice != null) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 12,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            item.memberPrice!,
                            style: const TextStyle(
                              fontSize: 20,
                              height: 31 / 20,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primary,
                            ),
                          ),
                          if (item.generalPrice != null)
                            Text(
                              item.generalPrice!,
                              style: const TextStyle(
                                fontSize: 12,
                                height: 19 / 12,
                                fontWeight: FontWeight.w400,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                    ] else if (item.isSideBarItem) ...[
                      const SizedBox(height: 6),
                      const Text(
                        '価格記載なし（惣菜・サラダバー）',
                        style: TextStyle(
                          fontSize: 12,
                          height: 19 / 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                    if (item.note != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        item.note!,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 19 / 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                    if (item.sourceLabel != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        item.sourceLabel!,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 19 / 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                    if (item.nutrition != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        item.nutrition!,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 19 / 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                    if (item.allergens != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        item.allergens!,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 19 / 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(
          height: 1,
          thickness: 1,
          color: AppColors.divider,
        ),
      ],
    );
  }

  Widget _buildItemName() {
    final query = highlightQuery?.trim() ?? '';
    if (query.isEmpty) {
      return Text(
        item.name,
        style: const TextStyle(
          fontSize: 16,
          height: 25 / 16,
          fontWeight: FontWeight.w500,
          color: AppColors.onSurface,
        ),
      );
    }

    final lowerName = item.name.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final spans = <InlineSpan>[];
    var start = 0;

    while (true) {
      final matchIndex = lowerName.indexOf(lowerQuery, start);
      if (matchIndex < 0) {
        if (start < item.name.length) {
          spans.add(
            TextSpan(
              text: item.name.substring(start),
              style: const TextStyle(
                fontSize: 16,
                height: 26 / 16,
                fontWeight: FontWeight.w500,
                color: AppColors.onSurface,
              ),
            ),
          );
        }
        break;
      }

      if (matchIndex > start) {
        spans.add(
          TextSpan(
            text: item.name.substring(start, matchIndex),
            style: const TextStyle(
              fontSize: 16,
              height: 26 / 16,
              fontWeight: FontWeight.w500,
              color: AppColors.onSurface,
            ),
          ),
        );
      }

      final matchedText = item.name.substring(
        matchIndex,
        matchIndex + query.length,
      );
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: AppColors.primary,
                width: 1,
              ),
            ),
            child: Text(
              matchedText,
              style: const TextStyle(
                fontSize: 16,
                height: 26 / 16,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      );

      start = matchIndex + query.length;
    }

    return Text.rich(TextSpan(children: spans));
  }
}
