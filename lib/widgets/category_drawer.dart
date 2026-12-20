import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/menu_models.dart';
import '../theme/app_theme.dart';

/// Slide-over category navigation drawer matching Figma node 205:519,
/// sized flexibly to fit any viewport width and height.
class CategoryDrawerOverlay extends StatelessWidget {
  const CategoryDrawerOverlay({
    super.key,
    required this.sections,
    required this.onClose,
    required this.onScrollToTop,
    required this.onSelectCategory,
  });

  final List<FloorSection> sections;
  final VoidCallback onClose;
  final VoidCallback onScrollToTop;
  final ValueChanged<String> onSelectCategory;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final drawerWidth = math.min(344.0, math.max(260.0, screenWidth - 24));

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: onClose,
            child: const ColoredBox(color: AppColors.backdrop),
          ),
        ),
        Positioned(
          left: 12,
          top: 16,
          bottom: 16,
          width: drawerWidth,
          child: Material(
            color: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(
                color: AppColors.surfaceContainerHigh,
                width: 1,
              ),
            ),
            elevation: 6,
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 64,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 24, right: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'カテゴリへ移動',
                          style: TextStyle(
                            fontSize: 18,
                            height: 22 / 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.onSurface,
                          ),
                        ),
                        SizedBox(
                          width: 48,
                          height: 44,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(22),
                            onTap: onClose,
                            child: const Center(
                              child: Text(
                                '閉じる',
                                style: TextStyle(
                                  fontSize: 12,
                                  height: 22 / 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                    children: [
                      _DrawerLinkButton(
                        label: 'メニューの先頭',
                        onTap: onScrollToTop,
                      ),
                      for (final section in sections) ...[
                        const SizedBox(height: 4),
                        Container(
                          height: 40,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            section.drawerTitle,
                            style: const TextStyle(
                              fontSize: 12,
                              height: 22 / 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        for (final category in section.categories) ...[
                          const SizedBox(height: 4),
                          _DrawerLinkButton(
                            label: category.drawerLabel,
                            onTap: () => onSelectCategory(category.id),
                          ),
                        ],
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DrawerLinkButton extends StatelessWidget {
  const _DrawerLinkButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          height: 40,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              height: 22 / 13,
              fontWeight: FontWeight.w400,
              color: AppColors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
