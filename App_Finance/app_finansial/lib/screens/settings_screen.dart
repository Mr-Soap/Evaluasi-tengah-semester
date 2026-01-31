import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_providers.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    final List<Color> availableColors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
      ),
      body: ListView(
        children: [
          // =======================
          // MODE TEMA (RadioGroup)
          // =======================
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Mode Tema',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          RadioGroup<ThemeMode>(
            groupValue: theme.themeMode,
            onChanged: (mode) {
              if (mode != null) {
                theme.setThemeMode(mode);
              }
            },
            child: Column(
              children: const [
                RadioListTile(
                  title: Text('Terang'),
                  value: ThemeMode.light,
                ),
                RadioListTile(
                  title: Text('Gelap'),
                  value: ThemeMode.dark,
                ),
                RadioListTile(
                  title: Text('Ikuti Sistem'),
                  value: ThemeMode.system,
                ),
              ],
            ),
          ),

          const Divider(height: 32),

          // =======================
          // PRIMARY COLOR PICKER
          // =======================
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Warna Utama',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: availableColors.map((color) {
                final bool isSelected =
                    theme.primaryColor.toARGB32() == color.toARGB32();

                return GestureDetector(
                  onTap: () {
                    theme.setPrimaryColor(color);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: isSelected
                          ? Border.all(
                              color: Theme.of(context).colorScheme.primary,
                              width: 3,
                            )
                          : null,
                    ),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: color,
                      child: isSelected
                          ? const Icon(
                              Icons.check,
                              color: Colors.white,
                            )
                          : null,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
