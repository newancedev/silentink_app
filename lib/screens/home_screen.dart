import 'package:flutter/material.dart';
import '../main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = SilentInkApp.of(context);

    return SafeArea(
      // SafeArea evita che il contenuto finisca sotto la status bar o il notch
      bottom: false, // false perché il bottom è gestito dalla navbar floating
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Mailbox 📬',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                // Toggle tema
                IconButton(
                  onPressed: app.toggleTheme,
                  icon: Icon(
                    app.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}