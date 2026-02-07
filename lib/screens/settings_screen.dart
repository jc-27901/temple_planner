import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../providers/temple_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Consumer2<SettingsProvider, TempleProvider>(
        builder: (context, settings, templeProvider, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SwitchListTile(
                title: const Text("Senior Citizen Mode"),
                subtitle: const Text("Shows relevant info like wheelchair access and priority darshan."),
                value: settings.isSeniorMode,
                onChanged: (val) {
                  settings.toggleSeniorMode(val);
                },
                secondary: const Icon(Icons.elderly),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: const Text("Clear Cached Data"),
                subtitle: const Text("Forces a re-fetch of temple data on next restart."),
                onTap: () async {
                  await templeProvider.clearCache();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Cache Cleared!")),
                    );
                  }
                },
              ),
              const Divider(),
              const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text("App Version"),
                subtitle: Text("1.0.0"),
              ),
              const ListTile(
                leading: Icon(Icons.privacy_tip_outlined),
                title: Text("Privacy Policy"),
                subtitle: Text("Data is stored locally on your device."),
              ),
            ],
          );
        },
      ),
    );
  }
}
