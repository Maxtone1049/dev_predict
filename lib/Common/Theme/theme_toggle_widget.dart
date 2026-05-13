import 'package:betspae/Core/Theme/theme_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ThemeToggleWidget extends StatelessWidget {
  final bool usePopupMenu;

  const ThemeToggleWidget({super.key, this.usePopupMenu = false});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ThemeViewModel>.reactive(
      viewModelBuilder: () => ThemeViewModel(),
      builder: (context, viewModel, child) {
        if (usePopupMenu) {
          return PopupMenuButton<ThemeMode>(
            onSelected: viewModel.setThemeMode,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: ThemeMode.light,
                child: Row(
                  children: [
                    const Icon(Icons.light_mode),
                    const SizedBox(width: 8),
                    const Text('Light'),
                    if (viewModel.themeMode == ThemeMode.light)
                      const SizedBox(width: 8),
                    if (viewModel.themeMode == ThemeMode.light)
                      const Icon(Icons.check, size: 16),
                  ],
                ),
              ),
              PopupMenuItem(
                value: ThemeMode.dark,
                child: Row(
                  children: [
                    const Icon(Icons.dark_mode),
                    const SizedBox(width: 8),
                    const Text('Dark'),
                    if (viewModel.themeMode == ThemeMode.dark)
                      const SizedBox(width: 8),
                    if (viewModel.themeMode == ThemeMode.dark)
                      const Icon(Icons.check, size: 16),
                  ],
                ),
              ),
              PopupMenuItem(
                value: ThemeMode.system,
                child: Row(
                  children: [
                    const Icon(Icons.settings_brightness),
                    const SizedBox(width: 8),
                    const Text('System'),
                    if (viewModel.themeMode == ThemeMode.system)
                      const SizedBox(width: 8),
                    if (viewModel.themeMode == ThemeMode.system)
                      const Icon(Icons.check, size: 16),
                  ],
                ),
              ),
            ],
            icon: Icon(
              viewModel.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
          );
        }

        return IconButton(
          icon: Icon(
            viewModel.isDarkMode ? Icons.dark_mode : Icons.light_mode,
          ),
          onPressed: viewModel.toggleTheme,
        );
      },
    );
  }
}
