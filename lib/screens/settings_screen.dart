import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:photo_journal/providers/auth_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Тема'),
            subtitle: const Text('Светлая'),
            onTap: () {
              // TODO: Implement theme selection
            },
          ),
          ListTile(
            title: const Text('Уведомления'),
            subtitle: const Text('Включены'),
            trailing: Switch(
              value: true,
              onChanged: (value) {
                // TODO: Implement notifications toggle
              },
            ),
          ),
          ListTile(
            title: const Text('Язык'),
            subtitle: const Text('Русский'),
            onTap: () {
              // TODO: Implement language selection
            },
          ),
          const Divider(),
          ListTile(
            title: const Text('Выход', style: TextStyle(color: Colors.red)),
            onTap: () => auth.signOut(),
          ),
        ],
      ),
    );
  }
}