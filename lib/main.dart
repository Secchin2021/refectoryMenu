import 'package:flutter/material.dart';
import 'screens/menu_browse_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const RefectoryMenuApp());
}

class RefectoryMenuApp extends StatelessWidget {
  const RefectoryMenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '食堂メニュー｜学サポ×Versear',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MenuBrowseScreen(),
    );
  }
}
