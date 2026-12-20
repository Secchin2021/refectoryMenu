import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:refectory_menu/data/menu_data.dart';
import 'package:refectory_menu/main.dart';

void main() {
  test('searchMenuItems returns 6 matches for からあげ', () {
    final results = searchMenuItems('からあげ');
    expect(results.length, 6);
  });

  testWidgets('MenuBrowseScreen renders and navigates to search on mobile', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const RefectoryMenuApp());

    expect(find.text('食堂メニュー'), findsOneWidget);
    expect(find.text('今日のごはんを、\nここから。'), findsOneWidget);

    await tester.tap(find.text('料理名を検索'));
    await tester.pumpAndSettle();

    expect(find.text('メニュー検索'), findsOneWidget);
    expect(find.text('「からあげ」の検索結果を見る'), findsOneWidget);

    await tester.tap(find.text('「からあげ」の検索結果を見る'));
    await tester.pumpAndSettle();

    expect(find.text('「からあげ」の検索結果'), findsOneWidget);
    expect(find.text('6件見つかりました。一致部分を枠で強調しています。'), findsOneWidget);
  });

  testWidgets('MenuBrowseScreen renders cleanly on desktop viewport', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const RefectoryMenuApp());

    expect(find.text('食堂メニュー'), findsOneWidget);
    expect(find.text('価格・掲載情報について'), findsOneWidget);

    await tester.tap(find.text('料理名を検索'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('「からあげ」の検索結果を見る'));
    await tester.pumpAndSettle();

    expect(find.text('「からあげ」の検索結果'), findsOneWidget);
  });
}
