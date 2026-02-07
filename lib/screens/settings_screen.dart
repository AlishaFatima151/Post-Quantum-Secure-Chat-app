import 'package:flutter/material.dart';
import '../theme.dart';
import 'about_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(title: const Text('Settings'), backgroundColor: AppTheme.cardDark),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          ListTile(
            leading: Icon(Icons.palette, color: AppTheme.primary),
            title: const Text('Theme'),
            subtitle: const Text('Dark only'),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.fingerprint, color: AppTheme.primary),
            title: const Text('Biometric / 2FA'),
            subtitle: const Text('Enable biometric or two-factor authentication'),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.delete, color: AppTheme.primary),
            title: const Text('Data Retention'),
            subtitle: const Text('Manage message history and auto-delete rules'),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.info_outline, color: AppTheme.primary),
            title: const Text('About QuantumCore'),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
            },
          ),
        ],
      ),
    );
  }
}
