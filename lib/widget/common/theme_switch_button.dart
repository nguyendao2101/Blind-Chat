import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_switcher.dart';

class ThemeSwitchButton extends StatelessWidget {
  const ThemeSwitchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeSwitcher>(
      builder: (context, themeSwitcher, child) {
        return IconButton(
          icon: Icon(
            themeSwitcher.isDarkMode ? Icons.light_mode : Icons.dark_mode,
          ),
          onPressed: () => themeSwitcher.toggleTheme(),
        );
      },
    );
  }
}
