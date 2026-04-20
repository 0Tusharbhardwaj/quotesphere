import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16)
            ),
            child: ListTile(
              leading: const Icon(Icons.dark_mode_outlined),
              title: const Text('Atmosphere Mode', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text("Switch between Deep Space and Light Atmosphere"),
              trailing: Switch(
                value: themeProvider.isDarkMode,
                onChanged: (val) {
                  themeProvider.toggleTheme();
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16)
            ),
            child: ListTile(
              leading: const Icon(Icons.notifications_active_outlined),
              title: const Text('Daily Notification', style: TextStyle(fontWeight: FontWeight.w600)),
              trailing: Switch(
                value: true, 
                onChanged: (val) {
                   ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Notifications Config Updated')),
                    );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
