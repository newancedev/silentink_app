import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class _NavItemData {
  final PhosphorIconData icon;
  final String label;
  const _NavItemData(this.icon, this.label);
}

class FloatingNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const FloatingNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<_NavItemData> _items = [
    _NavItemData(PhosphorIconsRegular.mailbox,        'Mailbox'),
    _NavItemData(PhosphorIconsRegular.buildingOffice, 'Post Office'),
    _NavItemData(PhosphorIconsRegular.users,          'Correspond.'),
    _NavItemData(PhosphorIconsRegular.userCircle,     'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    // Leggiamo i colori DAL TEMA — si aggiornano automaticamente
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 36),
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(36),
          border: Border.all(color: cs.outline, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black
                  .withOpacity(Theme.of(context).brightness == Brightness.dark
                      ? 0.4
                      : 0.10),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        // LayoutBuilder ci dà la larghezza reale del container a runtime
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemWidth = constraints.maxWidth / _items.length;
            const circleSize = 48.0;

            return Stack(
              alignment: Alignment.center,
              children: [
                // ── Cerchio animato (layer sotto le icone) ──────────────
                TweenAnimationBuilder<double>(
                  // Il tween parte dall'indice precedente e arriva al nuovo
                  tween: Tween<double>(
                    begin: currentIndex.toDouble(),
                    end: currentIndex.toDouble(),
                  ),
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  builder: (context, animatedIndex, _) {
                    // Posizione X del centro del cerchio
                    final centerX =
                        itemWidth * animatedIndex + itemWidth / 2;

                    return Positioned(
                      left: centerX - circleSize / 2,
                      child: Container(
                        width: circleSize,
                        height: circleSize,
                        decoration: BoxDecoration(
                          color: cs.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    );
                  },
                ),

                // ── Icone (layer sopra il cerchio) ──────────────────────
                Row(
                  children: List.generate(_items.length, (index) {
                    final isSelected = index == currentIndex;
                    return GestureDetector(
                      onTap: () => onTap(index),
                      behavior: HitTestBehavior.opaque,
                      child: SizedBox(
                        width: itemWidth,
                        height: 72,
                        child: Center(
                          child: Icon(
                            _items[index].icon,
                            size: 28,
                            // Icona selezionata: colore onPrimary (bianco/scuro su viola)
                            // Icona non selezionata: colore neutro del tema
                            color: isSelected
                                ? cs.onPrimary
                                : cs.onSurface,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}