// profile_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../navigation/nav_bar_provider.dart';
import '../navigation/nav_bar_item.dart';
import '../router/router_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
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
      ], selectedIndex: 2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      bottom: false,
      child: Center(child: Text('Correspondences')),
    );
  }
}