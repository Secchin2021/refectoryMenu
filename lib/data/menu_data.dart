import '../models/menu_models.dart';

const List<FloorSection> refectoryMenuSections = [
  FloorSection(
    id: 'floor_2f',
    badge: '2F',
    title: '2階軽食コーナー',
    drawerTitle: '2F  軽食コーナー',
    hoursLines: [
      '月・火・木・金曜  13:00~16:30',
      '水  13:00~16:30',
      '土日祝休み',
    ],
    categories: [
      MenuCategory(
        id: '2f_donburi',
        title: '丼もの',
        drawerLabel: '丼もの',
        headerImageAsset: 'assets/images/donburi_header.png',
        items: [
          MenuItem(
            number: '01',
            name: '三元豚の肉厚生姜焼き丼',
            memberPrice: '550円',
          ),
          MenuItem(
            number: '02',
            name: '牛カルビ丼',
            memberPrice: '550円',
          ),
          MenuItem(
            number: '03',
            name: '豚塩カルビ丼',
            memberPrice: '550円',
          ),
          MenuItem(
            number: '04',
            name: '豚キムチ丼',
            memberPrice: '550円',
          ),
        ],
      ),
      MenuCategory(
        id: '2f_noodles',
        title: '麺類',
        drawerLabel: '麺類',
        headerImageAsset: 'assets/images/noodles_header.png',
        items: [
          MenuItem(number: '01', name: 'わかめうどん', memberPrice: '270円'),
          MenuItem(number: '02', name: '海老天うどん', memberPrice: '400円'),
          MenuItem(number: '03', name: 'かき揚げうどん', memberPrice: '320円'),
          MenuItem(number: '04', name: 'カレーうどん', memberPrice: '370円'),
          MenuItem(
            number: '05',
            name: 'カルボナーラ',
            memberPrice: '420円',
            note: 'パスタ',
          ),
          MenuItem(
            number: '06',
            name: 'アラビアータ',
            memberPrice: '420円',
            note: 'パスタ',
          ),
          MenuItem(
            number: '07',
            name: 'ミートソース',
            memberPrice: '420円',
            note: 'パスタ',
          ),
        ],
      ),
      MenuCategory(
        id: '2f_curry',
        title: 'カレー',
        drawerLabel: 'カレー',
        items: [
          MenuItem(number: '01', name: 'カレーライス', memberPrice: '380円'),
        ],
      ),
      MenuCategory(
        id: '2f_alacarte',
        title: '一品・アラカルト',
        drawerLabel: '一品・アラカルト',
        items: [
          MenuItem(number: '01', name: 'たこ焼き(8個入り)', memberPrice: '220円'),
        ],
      ),
    ],
  ),
  FloorSection(
    id: 'floor_1f',
    badge: '1F',
    title: '1階食堂コーナー',
    drawerTitle: '1F  食堂コーナー',
    hoursLines: [
      '月・火・木・金曜  11:00~14:00',
      '水  11:00~13:00',
      '土日祝休み',
    ],
    categories: [
      MenuCategory(
        id: '1f_donburi',
        title: '丼もの',
        drawerLabel: '丼もの',
        headerImageAsset: 'assets/images/donburi_header.png',
        items: [
          MenuItem(
            number: '01',
            name: 'とり玉丼',
            memberPrice: '530円',
            generalPrice: '一般 583円',
            note: 'Sサイズ490円 / Lサイズ580円',
          ),
          MenuItem(
            number: '02',
            name: 'カツ玉丼',
            memberPrice: '500円',
            generalPrice: '一般 550円',
            note: 'Sサイズ470円 / Lサイズ550円',
          ),
          MenuItem(
            number: '03',
            name: 'からあげマヨ丼',
            memberPrice: '530円',
            generalPrice: '一般 583円',
            note: 'Sサイズ490円 / Lサイズ580円',
          ),
          MenuItem(
            number: '04',
            name: 'からあげ丼',
            memberPrice: '530円',
            generalPrice: '一般 583円',
            note: '鶏唐3個、醤油のたれ・焼きのり、Sサイズ490円 / Lサイズ580円',
          ),
          MenuItem(number: '05', name: '塩豚丼(Sサイズ)', memberPrice: '370円'),
          MenuItem(number: '06', name: '塩豚丼', memberPrice: '500円'),
          MenuItem(
            number: '07',
            name: '塩豚丼＆はいからうどん/そば',
            memberPrice: '590円',
          ),
          MenuItem(
            number: '08',
            name: 'からあげ丼',
            memberPrice: '450円',
            sourceLabel: 'アレルギー一覧より',
            nutrition: '807 kcal  ／  塩分 3.2 g',
            allergens: 'アレルギー：卵・小麦',
          ),
          MenuItem(
            number: '09',
            name: 'からあげマヨ丼',
            memberPrice: '450円',
            sourceLabel: 'アレルギー一覧より',
            nutrition: '918 kcal  ／  塩分 3.5 g',
            allergens: 'アレルギー：卵・小麦',
          ),
          MenuItem(
            number: '10',
            name: '豚大サービス丼',
            memberPrice: '380円',
            sourceLabel: 'アレルギー一覧より',
            nutrition: '500 kcal  ／  塩分 2.6 g',
            allergens: 'アレルギー：小麦',
          ),
          MenuItem(
            number: '11',
            name: 'とり玉丼',
            memberPrice: '450円',
            sourceLabel: 'アレルギー一覧より',
            nutrition: '837 kcal  ／  塩分 5.2 g',
            allergens: 'アレルギー：卵・小麦',
          ),
          MenuItem(
            number: '12',
            name: 'カツ玉丼',
            memberPrice: '430円',
            sourceLabel: 'アレルギー一覧より',
            nutrition: '804 kcal  ／  塩分 5.1 g',
            allergens: 'アレルギー：卵・乳・小麦',
          ),
          MenuItem(
            number: '13',
            name: '本格四川麻婆豆腐マグマ丼',
            memberPrice: '580円',
            sourceLabel: 'アレルギー一覧より',
            nutrition: '1117 kcal  ／  塩分 4.8 g',
            allergens: 'アレルギー：卵・乳・小麦',
          ),
          MenuItem(
            number: '14',
            name: 'からあげ&塩豚丼',
            memberPrice: '470円',
            sourceLabel: 'アレルギー一覧より',
            nutrition: '891 kcal  ／  塩分 2.7 g',
            allergens: 'アレルギー：卵・小麦',
          ),
          MenuItem(
            number: '15',
            name: 'からあげマヨ丼&牛焼肉',
            memberPrice: '470円',
            sourceLabel: 'アレルギー一覧より',
            nutrition: '946 kcal  ／  塩分 3.2 g',
            allergens: 'アレルギー：卵・小麦',
          ),
        ],
      ),
      MenuCategory(
        id: '1f_noodles',
        title: '麺類',
        drawerLabel: '麺類',
        headerImageAsset: 'assets/images/noodles_header.png',
        items: [
          MenuItem(
            number: '01',
            name: '塩ラーメン',
            memberPrice: '450円',
            generalPrice: '一般 495円',
            note: '麺大盛り +¥110',
          ),
          MenuItem(
            number: '02',
            name: 'とんこつラーメン',
            memberPrice: '450円',
            generalPrice: '一般 495円',
            note: '麺大盛り +¥110',
          ),
          MenuItem(
            number: '03',
            name: '醤油ラーメン',
            memberPrice: '450円',
            generalPrice: '一般 495円',
            note: '麺大盛り +¥110',
          ),
          MenuItem(
            number: '04',
            name: 'かけうどん(そば)',
            memberPrice: '240円',
            generalPrice: '一般 264円',
            note: '麺大盛り +¥80',
          ),
          MenuItem(
            number: '05',
            name: 'はいからうどん(そば)',
            memberPrice: '280円',
            generalPrice: '一般 308円',
            note: '麺大盛り +¥80',
          ),
          MenuItem(
            number: '06',
            name: 'きつねうどん(そば)',
            memberPrice: '300円',
            generalPrice: '一般 330円',
            note: '麺大盛り +¥80',
          ),
          MenuItem(
            number: '07',
            name: '山菜うどん(そば)',
            memberPrice: '300円',
            generalPrice: '一般 310円',
          ),
          MenuItem(
            number: '08',
            name: '野菜かき揚げうどん(そば)',
            memberPrice: '370円',
            generalPrice: '一般 396円',
          ),
          MenuItem(
            number: '09',
            name: 'ハンバーグトマトクリーム',
            memberPrice: '500円',
            generalPrice: '一般 550円',
            note: 'パスタ Lサイズ¥550 LLサイズ¥600',
          ),
        ],
      ),
      MenuCategory(
        id: '1f_curry',
        title: 'カレー',
        drawerLabel: 'カレー',
        items: [
          MenuItem(
            number: '01',
            name: 'カレーライス',
            memberPrice: '430円',
            generalPrice: '一般 462円',
            note: 'Sサイズ¥340 / Lサイズ¥540',
          ),
          MenuItem(
            number: '02',
            name: 'カツカレーライス',
            memberPrice: '630円',
            generalPrice: '一般 682円',
            note: 'Sサイズ¥540 / Lサイズ¥740',
          ),
        ],
      ),
      MenuCategory(
        id: '1f_alacarte',
        title: '一品・アラカルト',
        drawerLabel: '一品・アラカルト',
        items: [
          MenuItem(
            number: '01',
            name: 'みそ汁',
            memberPrice: '40円',
            generalPrice: '一般 44円',
          ),
          MenuItem(
            number: '02',
            name: 'おろし豚カツ',
            memberPrice: '430円',
            generalPrice: '一般 473円',
            note: 'Sサイズ¥240',
          ),
          MenuItem(
            number: '03',
            name: '豚カツ(ポークソース)',
            memberPrice: '430円',
            generalPrice: '一般 473円',
            note: 'Sサイズ¥240',
          ),
          MenuItem(
            number: '04',
            name: '鶏唐&豚しょうが焼き',
            memberPrice: '430円',
            generalPrice: '一般 473円',
          ),
          MenuItem(
            number: '05',
            name: 'タルタルチキン',
            memberPrice: '350円',
            generalPrice: '一般 385円',
          ),
          MenuItem(
            number: '06',
            name: '豚しょうが焼き',
            memberPrice: '390円',
            generalPrice: '一般 429円',
          ),
        ],
      ),
      MenuCategory(
        id: '1f_rice',
        title: 'ご飯・ライス',
        drawerLabel: 'ご飯・ライス',
        items: [
          MenuItem(
            number: '01',
            name: 'ご飯(小サイズ)',
            memberPrice: '130円',
            generalPrice: '一般 180円',
          ),
          MenuItem(
            number: '02',
            name: 'ご飯(中サイズ)',
            memberPrice: '170円',
            generalPrice: '一般 250円',
          ),
          MenuItem(
            number: '03',
            name: 'ご飯(大サイズ)',
            memberPrice: '230円',
            generalPrice: '一般 340円',
          ),
        ],
      ),
      MenuCategory(
        id: '1f_drink',
        title: 'ドリンク',
        drawerLabel: 'ドリンク',
        items: [
          MenuItem(
            number: '01',
            name: '綾鷹',
            memberPrice: '100円',
            note: 'キャンペーン価格',
          ),
        ],
      ),
    ],
  ),
  FloorSection(
    id: 'floor_sides',
    badge: '1F',
    title: '惣菜・サラダバー',
    drawerTitle: '1F  惣菜・サラダバー',
    missingPriceNotice: '以下の商品は資料に価格の記載がありません。',
    categories: [
      MenuCategory(
        id: 'sides_fried',
        title: '惣菜バー｜揚げ物・焼き物',
        drawerLabel: '揚げ物・焼き物',
        items: [
          MenuItem(name: 'えび天シンデレラ', isSideBarItem: true),
          MenuItem(name: 'えび天甘酢', isSideBarItem: true),
          MenuItem(name: 'サクッとチキンシンデレラ', isSideBarItem: true),
          MenuItem(name: 'サクッとチキン甘酢', isSideBarItem: true),
          MenuItem(name: 'チキンカツタルタル', isSideBarItem: true),
          MenuItem(name: '照り焼チキン', isSideBarItem: true),
          MenuItem(name: 'ハーブチキン', isSideBarItem: true),
          MenuItem(name: 'タンドリーチキン', isSideBarItem: true),
          MenuItem(name: 'イカフライタルタル', isSideBarItem: true),
          MenuItem(name: '豚カツトマトソース', isSideBarItem: true),
          MenuItem(name: '中華春巻き', isSideBarItem: true),
          MenuItem(name: '海鮮シュウマイ', isSideBarItem: true),
          MenuItem(name: 'フライドポテト', isSideBarItem: true),
          MenuItem(name: '肉団子甘酢', isSideBarItem: true),
        ],
      ),
      MenuCategory(
        id: 'sides_salad',
        title: 'サラダバー',
        drawerLabel: 'サラダバー',
        items: [
          MenuItem(name: 'サニーレタス', isSideBarItem: true),
          MenuItem(name: 'レタス', isSideBarItem: true),
          MenuItem(name: 'キャベツ千切り', isSideBarItem: true),
          MenuItem(name: 'キュウリ', isSideBarItem: true),
          MenuItem(name: 'ミニトマト', isSideBarItem: true),
          MenuItem(name: 'コーン', isSideBarItem: true),
          MenuItem(name: '人参千切り', isSideBarItem: true),
          MenuItem(name: 'たまねぎスライス', isSideBarItem: true),
          MenuItem(name: '水菜', isSideBarItem: true),
          MenuItem(name: 'ポテトサラダ', isSideBarItem: true),
          MenuItem(name: 'スパゲティーサラダ', isSideBarItem: true),
          MenuItem(name: 'マカロニサラダ', isSideBarItem: true),
          MenuItem(name: 'なんきんとさつま芋サラダ', isSideBarItem: true),
          MenuItem(name: 'その他和え物サラダ', isSideBarItem: true),
        ],
      ),
      MenuCategory(
        id: 'sides_fish',
        title: '惣菜バー｜魚メニュー',
        drawerLabel: '魚メニュー',
        items: [
          MenuItem(name: 'サバの味噌煮', isSideBarItem: true),
          MenuItem(name: 'わかさぎの南蛮', isSideBarItem: true),
          MenuItem(name: 'わかさぎのマリネ', isSideBarItem: true),
          MenuItem(name: 'さごしの天ぷら', isSideBarItem: true),
          MenuItem(name: 'さごしの塩焼き', isSideBarItem: true),
          MenuItem(name: '太刀魚の塩焼き', isSideBarItem: true),
          MenuItem(name: '太刀魚のマリネ', isSideBarItem: true),
          MenuItem(name: 'イカゲソの天ぷら', isSideBarItem: true),
          MenuItem(name: 'イカゲソのマリネ', isSideBarItem: true),
        ],
      ),
      MenuCategory(
        id: 'sides_japanese',
        title: '惣菜バー｜和惣菜',
        drawerLabel: '和惣菜',
        items: [
          MenuItem(name: '肉じゃが', isSideBarItem: true),
          MenuItem(name: 'ひじき煮', isSideBarItem: true),
          MenuItem(name: 'きんぴらゴボウ', isSideBarItem: true),
          MenuItem(name: '切干大根', isSideBarItem: true),
          MenuItem(name: '筑前煮', isSideBarItem: true),
          MenuItem(name: '南瓜煮', isSideBarItem: true),
          MenuItem(name: 'ピーマンじゃこ', isSideBarItem: true),
          MenuItem(name: '玉子焼き', isSideBarItem: true),
          MenuItem(name: '茄子の南蛮', isSideBarItem: true),
          MenuItem(name: '茄子のあんかけ', isSideBarItem: true),
          MenuItem(name: '竹輪の磯部揚げ', isSideBarItem: true),
          MenuItem(name: '蓮根の挟み揚げ', isSideBarItem: true),
        ],
      ),
      MenuCategory(
        id: 'sides_chinese',
        title: '惣菜バー｜中華系おかず',
        drawerLabel: '中華系おかず',
        items: [
          MenuItem(name: '豚キムチ', isSideBarItem: true),
          MenuItem(name: 'チンジャオロース', isSideBarItem: true),
          MenuItem(name: '肉団子甘酢', isSideBarItem: true),
          MenuItem(name: '回鍋肉', isSideBarItem: true),
          MenuItem(name: '酢豚', isSideBarItem: true),
        ],
      ),
    ],
  ),
];

/// Searches across all floors and categories by case-insensitive substring match.
List<SearchResultEntry> searchMenuItems(String rawQuery) {
  final query = rawQuery.trim();
  if (query.isEmpty) {
    return const [];
  }
  final lowerQuery = query.toLowerCase();
  final results = <SearchResultEntry>[];

  for (final section in refectoryMenuSections) {
    for (final category in section.categories) {
      for (final item in category.items) {
        if (item.name.toLowerCase().contains(lowerQuery)) {
          results.add(
            SearchResultEntry(
              floorTitle: section.title,
              categoryTitle: category.title,
              item: item,
            ),
          );
        }
      }
    }
  }
  return results;
}
