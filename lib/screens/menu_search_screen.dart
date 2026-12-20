import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/mobile_shell.dart';
import 'menu_search_results_screen.dart';

/// Screen 02: Responsive search entry & example query selection matching Figma node 205:451.
class MenuSearchScreen extends StatefulWidget {
  const MenuSearchScreen({super.key});

  @override
  State<MenuSearchScreen> createState() => _MenuSearchScreenState();
}

class _MenuSearchScreenState extends State<MenuSearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _navigateToResults([String? overrideQuery]) {
    final query = (overrideQuery ?? _controller.text).trim();
    final effectiveQuery = query.isEmpty ? 'からあげ' : query;

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MenuSearchResultsScreen(query: effectiveQuery),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: MobileWebShell(
        maxContentWidth: 840,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth >= 640 ? 24.0 : 16.0;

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
                          onPressed: () => Navigator.of(context).pop(),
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            textInputAction: TextInputAction.search,
                            onSubmitted: (_) => _navigateToResults(),
                            style: const TextStyle(
                              fontSize: 16,
                              height: 26 / 16,
                              fontWeight: FontWeight.w400,
                              color: AppColors.onSurface,
                            ),
                            decoration: const InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              hintText: '料理名を検索',
                              hintStyle: TextStyle(
                                fontSize: 16,
                                height: 26 / 16,
                                fontWeight: FontWeight.w400,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 56,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => _navigateToResults(),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 6),
                              child: Text(
                                '検索',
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
                        const Text(
                          'メニューを探す',
                          style: TextStyle(
                            fontSize: 24,
                            height: 38 / 24,
                            fontWeight: FontWeight.w500,
                            color: AppColors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          '料理名の一部から探せます。一致する文字は、色付きの枠で強調します。',
                          style: TextStyle(
                            fontSize: 14,
                            height: 22 / 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '検索例を試す',
                                style: TextStyle(
                                  fontSize: 16,
                                  height: 26 / 16,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'このプロトタイプでは「からあげ」の検索を体験できます。',
                                style: TextStyle(
                                  fontSize: 13,
                                  height: 21 / 13,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Material(
                                color: AppColors.surface,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(22),
                                  side: const BorderSide(
                                    color: AppColors.primary,
                                    width: 1,
                                  ),
                                ),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(22),
                                  onTap: () => _navigateToResults('からあげ'),
                                  child: Container(
                                    width: 130,
                                    padding: const EdgeInsets.all(12),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'からあげ',
                                      style: TextStyle(
                                        fontSize: 14,
                                        height: 22 / 14,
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
                        const SizedBox(height: 20),
                        Material(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(28),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(28),
                            onTap: () => _navigateToResults('からあげ'),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              alignment: Alignment.center,
                              child: const Text(
                                '「からあげ」の検索結果を見る',
                                style: TextStyle(
                                  fontSize: 14,
                                  height: 22 / 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.onPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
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
                                '検索機能の操作サンプル',
                                style: TextStyle(
                                  fontSize: 13,
                                  height: 21 / 13,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                '自由入力ではなく、検索語を選んで結果画面へ移動する動作例です。',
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
