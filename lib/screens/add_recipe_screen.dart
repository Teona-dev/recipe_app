import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../blocs/posts/posts_bloc.dart';
import '../blocs/posts/posts_event.dart';
import '../blocs/profile/profile_cubit.dart';
import '../models/post.dart';

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();

  File? _image;

  Future<void> _pickImage() async {
    final picker = ImagePicker();

    final picked = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  void _showAddRecipeModal() {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Добавить рецепт'),
          content: const Text(
            'Заполните название блюда, комментарий и выберите фотографию.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Понятно'),
            ),
          ],
        );
      },
    );
  }

  void _publishPost() {
    final title = _titleController.text.trim();
    final comment = _commentController.text.trim();

    if (title.isEmpty || comment.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Заполните все поля'),
        ),
      );
      return;
    }

    final profile = context.read<ProfileCubit>().state;

    final post = Post(
      id: '',
      userName: profile.name,
      text: comment,
      recipeTitle: title,
      imagePath: _image?.path ?? '',
      createdAt: DateTime.now(),
    );

    context.read<PostsBloc>().add(AddPostEvent(post));

    _titleController.clear();
    _commentController.clear();

    setState(() {
      _image = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Рецепт опубликован'),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = _image != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Добавить рецепт'),
        actions: [
          IconButton(
            onPressed: _showAddRecipeModal,
            icon: const Icon(Icons.help_outline),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Название блюда',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _commentController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Комментарий',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            if (hasImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.file(
                  _image!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              )
            else
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.orange.shade50,
                ),
                child: const Icon(
                  Icons.image,
                  size: 80,
                ),
              ),

            const SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.photo),
              label: const Text('Выбрать фото'),
            ),

            const SizedBox(height: 16),

            FilledButton.icon(
              onPressed: _publishPost,
              icon: const Icon(Icons.send),
              label: const Text('Опубликовать'),
            ),
          ],
        ),
      ),
    );
  }
}