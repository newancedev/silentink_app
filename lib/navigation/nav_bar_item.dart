import 'package:flutter/material.dart';

@immutable
class NavBarItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const NavBarItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });
}