import 'package:flutter/material.dart';
import '../models/recipe.dart';

class RecipeDetailsScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetailsScreen({
    super.key,
    required this.recipe,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              recipe.image,
              height: 240,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),

          Text(
            recipe.title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(Icons.timer),
              const SizedBox(width: 8),
              Text('${recipe.readyInMinutes} минут'),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            'Описание',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Это отдельный экран с подробной информацией о рецепте. '
            'В реальном приложении сюда можно добавить ингредиенты, шаги приготовления и калорийность.',
          ),
        ],
      ),
    );
  }
}