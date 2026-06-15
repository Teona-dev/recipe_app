import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/profile/profile_cubit.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Выход из аккаунта'),
          content: const Text('Очистить локальные данные профиля?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Отмена'),
            ),
            FilledButton(
              onPressed: () {
                context.read<ProfileCubit>().logout();
                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Вы вышли из аккаунта'),
                  ),
                );
              },
              child: const Text('Выйти'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final widgets = [
      'Scaffold',
      'AppBar',
      'Card',
      'ListTile',
      'TextField',
      'ElevatedButton',
      'AlertDialog',
      'NavigationBar',
      'SnackBar',
      'CircleAvatar',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: Icon(Icons.info),
              title: Text('Приложение'),
              subtitle: Text('Recipe App, учебный проект Flutter'),
            ),
          ),
          const SizedBox(height: 12),

          Card(
            child: ListTile(
              leading: const Icon(Icons.widgets),
              title: const Text('Material widgets'),
              subtitle: Text(widgets.join(', ')),
            ),
          ),
          const SizedBox(height: 12),

          Card(
            child: ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Выйти из аккаунта'),
              subtitle: const Text('Очистить сохранённые данные'),
              onTap: () => _showLogoutDialog(context),
            ),
          ),
        ],
      ),
    );
  }
}