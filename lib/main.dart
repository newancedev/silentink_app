import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/main_scaffold.dart';

void main() {
  runApp(const SilentInkApp());
}

class SilentInkApp extends StatefulWidget {
  const SilentInkApp({super.key});

  // Questo pattern permette a qualsiasi widget figlio di
  // chiamare SilentInkApp.of(context).toggleTheme() per cambiare tema
  static _SilentInkAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_SilentInkAppState>()!;

  @override
  State<SilentInkApp> createState() => _SilentInkAppState();
}

class _SilentInkAppState extends State<SilentInkApp> {
  ThemeMode _themeMode = ThemeMode.dark; // default theme

  void toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  bool get isDark => _themeMode == ThemeMode.dark;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Silent Ink',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: const MainScaffold(),
    );
  }
}