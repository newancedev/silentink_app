// lib/navigation/nav_bar_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'nav_bar_item.dart';

class NavBarState {
  final List<NavBarItem> items;
  final int selectedIndex;
  final bool visible;

  const NavBarState({
    this.items = const [],
    this.selectedIndex = 0,
    this.visible = false,
  });

  NavBarState copyWith({
    List<NavBarItem>? items,
    int? selectedIndex,
    bool? visible,
  }) {
    return NavBarState(
      items: items ?? this.items,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      visible: visible ?? this.visible,
    );
  }
}

class NavBarNotifier extends Notifier<NavBarState> {
  @override
  NavBarState build() => const NavBarState();

  void selectIndexSilently(int index) {
  if (state.selectedIndex == index) return;
  state = state.copyWith(selectedIndex: index);
}

  void setItems(List<NavBarItem> items, {int selectedIndex = 0}) {
    state = NavBarState(
      items: items,
      selectedIndex: selectedIndex,
      visible: true,
    );
  }

  void selectIndex(int index) {
    if (state.selectedIndex == index) return;
    // Prima aggiorna l'indice visivo, poi esegui l'onTap
    state = state.copyWith(selectedIndex: index);
    state.items[index].onTap();
  }

  void hide() {
    state = state.copyWith(visible: false);
  }
}

final navBarProvider =
    NotifierProvider<NavBarNotifier, NavBarState>(NavBarNotifier.new);