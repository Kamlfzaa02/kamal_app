import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Notifikasi'),
            subtitle: const Text('Terima pemberitahuan task'),
            value: _notifications,
            onChanged: (v) => setState(() => _notifications = v),
            secondary: const Icon(Icons.notifications_outlined),
          ),
          SwitchListTile(
            title: const Text('Mode Gelap'),
            subtitle: const Text('Aktifkan tema gelap (placeholder)'),
            value: _darkMode,
            onChanged: (v) => setState(() => _darkMode = v),
            secondary: const Icon(Icons.dark_mode_outlined),
          ),
          const SizedBox(height: 24),
          ListTile(
            leading: const Icon(Icons.restore),
            title: const Text('Reset data (demo)'),
            onTap: () {
              // placeholder: implement reset jika perlu
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Fitur demo')));
            },
          ),
        ],
      ),
    );
  }
}
