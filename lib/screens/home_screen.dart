import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../navigation/nav_bar_provider.dart';
import '../navigation/nav_bar_item.dart';
import '../router/router_provider.dart';
import 'detail_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Una volta sola, dopo il primo frame
    WidgetsBinding.instance.addPostFrameCallback((_) => _setNavBarItems());
  }

  void _setNavBarItems() {
    ref.read(navBarProvider.notifier).setItems([
      NavBarItem(
        icon: PhosphorIconsRegular.mailbox,
        label: 'Mailbox',
        onTap: () => ref.read(routerProvider.notifier).switchTab(0),
      ),
      NavBarItem(
        icon: PhosphorIconsRegular.buildingOffice,
        label: 'Post Office',
        onTap: () => ref.read(routerProvider.notifier).switchTab(1),
      ),
      NavBarItem(
        icon: PhosphorIconsRegular.users,
        label: 'Correspond.',
        onTap: () => ref.read(routerProvider.notifier).switchTab(2),
      ),
      NavBarItem(
        icon: PhosphorIconsRegular.userCircle,
        label: 'Profile',
        onTap: () => ref.read(routerProvider.notifier).switchTab(3),
      ),
    ], selectedIndex: ref.read(routerProvider).rootIndex);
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
              'Mailbox',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            _MailCard(
              title: 'Documento importante',
              subtitle: 'Tocca per aprire il dettaglio',
              onTap: () => ref
                  .read(routerProvider.notifier)
                  .push(const DetailScreen()),
            ),
          ],
        ),
      ),
    );
  }
}

class _MailCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MailCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cs.outline),
        ),
        child: Row(
          children: [
            Icon(Icons.mail_outline_rounded, color: cs.primary, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: TextStyle(
                          color: cs.onSurface.withOpacity(0.6),
                          fontSize: 13)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: cs.onSurface.withOpacity(0.4)),
          ],
        ),
      ),
    );
  }
}