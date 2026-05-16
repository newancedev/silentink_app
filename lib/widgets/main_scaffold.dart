// lib/widgets/main_scaffold.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../navigation/adaptive_nav_bar.dart';
import '../navigation/nav_bar_provider.dart';
import '../router/router_provider.dart';

class MainScaffold extends ConsumerWidget {
  const MainScaffold({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    // Sincronizza l'indice visivo della navbar con la tab attiva,
    // ma solo quando siamo sulle schermate root (non nei detail)
    if (!router.hasDetail) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final navBar = ref.read(navBarProvider);
        if (navBar.selectedIndex != router.rootIndex) {
          ref.read(navBarProvider.notifier)
              .selectIndexSilently(router.rootIndex);
        }
      });
    }

    return Scaffold(
      extendBody: true,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: KeyedSubtree(
          key: ValueKey(router.currentKey),
          child: router.current,
        ),
      ),
      bottomNavigationBar: const AdaptiveNavBar(),
    );
  }
}