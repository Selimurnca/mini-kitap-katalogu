import 'package:flutter/material.dart';

import '../theme.dart';

class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeMode,
      builder: (context, mode, _) {
        final isDark = mode == ThemeMode.dark;
        return IconButton(
          tooltip: isDark ? 'Aydınlık tema' : 'Karanlık tema',
          icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
          onPressed: () =>
              themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark,
        );
      },
    );
  }
}
