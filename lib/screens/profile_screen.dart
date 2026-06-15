import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../blocs/profile/profile_cubit.dart';
import '../blocs/profile/profile_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _pickAvatar(BuildContext context) async {
    final picker = ImagePicker();

    final picked = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (picked != null && context.mounted) {
      await context.read<ProfileCubit>().updateAvatar(picked.path);
    }
  }

  void _editName(BuildContext context, String currentName) {
    final controller = TextEditingController(text: currentName);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Изменить имя'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Имя',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Отмена'),
            ),
            FilledButton(
              onPressed: () {
                context.read<ProfileCubit>().updateName(controller.text);
                Navigator.pop(context);
              },
              child: const Text('Сохранить'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final hasAvatar = state.avatarPath.isNotEmpty;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Профиль'),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => _pickAvatar(context),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: hasAvatar
                        ? FileImage(File(state.avatarPath))
                        : null,
                    child: hasAvatar
                        ? null
                        : const Icon(
                            Icons.person,
                            size: 60,
                          ),
                  ),
                ),
                const SizedBox(height: 20),

                Text(
                  state.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: () => _editName(context, state.name),
                  icon: const Icon(Icons.edit),
                  label: const Text('Изменить имя'),
                ),

                const SizedBox(height: 12),

                OutlinedButton.icon(
                  onPressed: () => _pickAvatar(context),
                  icon: const Icon(Icons.photo_camera),
                  label: const Text('Выбрать аватар'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}