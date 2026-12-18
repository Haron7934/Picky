
import 'package:flutter/material.dart';
import 'features/home/home_screen.dart';
import 'core/theme/picky_theme.dart';

class PickyApp extends StatefulWidget {
  const PickyApp({super.key});

  @override
  State<PickyApp> createState() => _PickyAppState();
}

class _PickyAppState extends State<PickyApp> {
  bool isEnglish = false;

  void toggleLanguage() => setState(() => isEnglish = !isEnglish);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PICKY',
      debugShowCheckedModeBanner: false,
      theme: PickyTheme.dark(),
      home: HomeScreen(
        isEnglish: isEnglish,
        onToggleLanguage: toggleLanguage,
      ),
    );
  }
}
