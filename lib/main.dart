import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme/app_theme.dart';
import 'widgets/main_scaffold.dart';

void main() {
  runApp(
    // ProviderScope è il contenitore di tutti i provider Riverpod.
    // Deve wrappare l'intera app — di solito è il widget più esterno.
    const ProviderScope(
      child: SilentInkApp(),
    ),
  );
}

class SilentInkApp extends ConsumerWidget {
  const SilentInkApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'SilentInk',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: const MainScaffold(),
    );
  }
}