// lib/navigation/adaptive_nav_bar.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:silentink_app/navigation/nav_bar_item.dart';
import 'nav_bar_provider.dart';

const double _kItemWidth = 68.0;
const double _kNavHeight = 68.0;
const double _kCircleSize = 50.0;
// Padding orizzontale interno alla pill (per ogni lato)
const double _kPillPadding = 8.0;

// Calcola la larghezza totale della pill dato il numero di item
double _pillWidth(int itemCount) =>
    itemCount * _kItemWidth + _kPillPadding * 2;

class AdaptiveNavBar extends ConsumerWidget {
  const AdaptiveNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navBar = ref.watch(navBarProvider);

    return SizedBox(
      height: _kNavHeight + 36 + 16,
      child: AnimatedSlide(
        offset: navBar.visible ? Offset.zero : const Offset(0, 1.5),
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
        child: AnimatedOpacity(
          opacity: navBar.visible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 250),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 36),
            child: _NavBarPill(
              items: navBar.items,
              selectedIndex: navBar.selectedIndex,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBarPill extends ConsumerWidget {
  final List<NavBarItem> items;
  final int selectedIndex;

  const _NavBarPill({
    required this.items,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
        // Larghezza calcolata una volta sola qui — nessun altro widget
        // la ricalcola o la restringe con padding aggiuntivi
        width: _pillWidth(items.length),
        height: _kNavHeight,
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(_kNavHeight / 2),
          border: Border.all(color: cs.outline, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.4 : 0.12),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(_kNavHeight / 2),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 280),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.93, end: 1.0)
                    .animate(animation),
                child: child,
              ),
            ),
            child: _NavBarRow(
              key: ValueKey(items.length),
              items: items,
              selectedIndex: selectedIndex,
              ref: ref,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBarRow extends StatelessWidget {
  final List<NavBarItem> items;
  final int selectedIndex;
  final WidgetRef ref;

  const _NavBarRow({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.ref,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // Questa SizedBox ha esattamente la stessa larghezza della pill:
    // nessun Padding interno che sottrae spazio alla Row
    return SizedBox(
      width: _pillWidth(items.length),
      height: _kNavHeight,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // ── Cerchio animato ──────────────────────────────────────
          _AnimatedCircle(
            selectedIndex: selectedIndex,
            itemCount: items.length,
            color: cs.primary,
          ),

          // ── Icone ────────────────────────────────────────────────
          // Row centrata nello Stack: le icone occupano esattamente
          // items.length * _kItemWidth, centrate dentro la pill
          // (i _kPillPadding laterali rimangono come spazio visivo)
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(items.length, (index) {
              final isSelected = index == selectedIndex;
              return GestureDetector(
                onTap: () =>
                    ref.read(navBarProvider.notifier).selectIndex(index),
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  width: _kItemWidth,
                  height: _kNavHeight,
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        items[index].icon,
                        key: ValueKey(
                            '${items[index].label}_$isSelected'),
                        size: 26,
                        color: isSelected
                            ? cs.onPrimary
                            : cs.onSurface.withOpacity(0.55),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _AnimatedCircle extends StatefulWidget {
  final int selectedIndex;
  final int itemCount;
  final Color color;

  const _AnimatedCircle({
    required this.selectedIndex,
    required this.itemCount,
    required this.color,
  });

  @override
  State<_AnimatedCircle> createState() => _AnimatedCircleState();
}

class _AnimatedCircleState extends State<_AnimatedCircle> {
  late double _previousIndex;

  @override
  void initState() {
    super.initState();
    _previousIndex = widget.selectedIndex.toDouble();
  }

  @override
  void didUpdateWidget(_AnimatedCircle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _previousIndex = oldWidget.selectedIndex.toDouble();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Il cerchio si posiziona rispetto alla SizedBox che ha larghezza
    // _pillWidth(itemCount). Le icone sono centrate in quella stessa
    // larghezza, quindi l'offset del cerchio usa lo stesso sistema.
    //
    // Centro della pill = _pillWidth / 2
    // Centro dell'item i = _kPillPadding + i * _kItemWidth + _kItemWidth / 2
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(
        begin: _previousIndex,
        end: widget.selectedIndex.toDouble(),
      ),
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeInOut,
      builder: (context, value, _) {
        final double centerX =
            _kPillPadding + value * _kItemWidth + _kItemWidth / 2;

        return Positioned(
          left: centerX - _kCircleSize / 2,
          top: (_kNavHeight - _kCircleSize) / 2,
          child: Container(
            width: _kCircleSize,
            height: _kCircleSize,
            decoration: BoxDecoration(
              color: widget.color,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }
}