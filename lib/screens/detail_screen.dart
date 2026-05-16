import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../navigation/nav_bar_provider.dart';
import '../navigation/nav_bar_item.dart';
import '../router/router_provider.dart';

class DetailScreen extends ConsumerStatefulWidget {
  const DetailScreen({super.key});

  @override
  ConsumerState<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends ConsumerState<DetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _setNavBarItems());
  }

  void _setNavBarItems() {
    ref.read(navBarProvider.notifier).setItems([
      NavBarItem(
        icon: PhosphorIconsRegular.arrowLeft,
        label: 'Indietro',
        onTap: () => ref.read(routerProvider.notifier).pop(),
      ),
      NavBarItem(
        icon: PhosphorIconsRegular.pencil,
        label: 'Modifica',
        onTap: () {},
      ),
      NavBarItem(
        icon: PhosphorIconsRegular.trash,
        label: 'Elimina',
        onTap: () {},
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dettaglio Documento',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              'La navbar mostra 3 azioni contestuali.\n\n'
              'Premi ← per tornare alla Home.',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}