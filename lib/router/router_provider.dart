// lib/router/router_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/search_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/settings_screen.dart';

// Le 4 schermate principali, nell'ordine delle tab
final List<Widget> rootScreens = [
  const HomeScreen(),
  const SearchScreen(),
  const ProfileScreen(),
  const SettingsScreen(),
];

class RouterState {
  // Indice della tab principale attiva (0-3)
  final int rootIndex;
  // Stack di schermate di dettaglio sopra la tab corrente.
  // Vuoto = siamo sulla tab root.
  final List<Widget> detailStack;

  const RouterState({
    this.rootIndex = 0,
    this.detailStack = const [],
  });

  // La schermata da mostrare: detail in cima se presente, altrimenti la tab root
  Widget get current =>
      detailStack.isNotEmpty ? detailStack.last : rootScreens[rootIndex];

  // Chiave unica per AnimatedSwitcher: cambia quando cambia schermata
  String get currentKey =>
      detailStack.isNotEmpty ? 'detail_${detailStack.length}' : 'root_$rootIndex';

  bool get hasDetail => detailStack.isNotEmpty;

  RouterState switchTab(int index) => RouterState(
        rootIndex: index,
        detailStack: const [], // resetta i detail quando si cambia tab
      );

  RouterState push(Widget screen) => RouterState(
        rootIndex: rootIndex,
        detailStack: [...detailStack, screen],
      );

  RouterState pop() => RouterState(
        rootIndex: rootIndex,
        detailStack: detailStack.isEmpty
            ? const []
            : detailStack.sublist(0, detailStack.length - 1),
      );
}

class RouterNotifier extends Notifier<RouterState> {
  @override
  RouterState build() => const RouterState();

  void switchTab(int index) {
    state = state.switchTab(index);
  }

  void push(Widget screen) {
    state = state.push(screen);
  }

  void pop() {
    state = state.pop();
  }
}

final routerProvider =
    NotifierProvider<RouterNotifier, RouterState>(RouterNotifier.new);