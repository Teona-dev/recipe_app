import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/recipes/recipes_bloc.dart';
import '../blocs/recipes/recipes_state.dart';
import '../blocs/posts/posts_bloc.dart';
import '../blocs/posts/posts_state.dart';
import 'recipe_details_screen.dart';
import 'user_profile_screen.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  void _showInfoModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return const Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            'Здесь отображаются рецепты из API и посты пользователей из Firebase.',
            style: TextStyle(fontSize: 18),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Лента рецептов'),
        actions: [
          IconButton(
            onPressed: () => _showInfoModal(context),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Рецепты из API',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          BlocBuilder<RecipesBloc, RecipesState>(
            builder: (context, state) {
              if (state is RecipesLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is RecipesLoaded) {
                return Column(
                  children: state.recipes.map((recipe) {
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: ClipOval(
                            child: Image.network(
                              recipe.image,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.restaurant);
                              },
                            ),
                          ),
                        ),
                        title: Text(recipe.title),
                        subtitle: Text('${recipe.readyInMinutes} мин.'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RecipeDetailsScreen(
                                recipe: recipe,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }).toList(),
                );
              }

              return const Text('Не удалось загрузить рецепты');
            },
          ),
          const SizedBox(height: 24),
          const Text(
            'Посты пользователей',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          BlocBuilder<PostsBloc, PostsState>(
            builder: (context, state) {
              if (state is PostsLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is PostsLoaded) {
                if (state.posts.isEmpty) {
                  return const Text('Постов пока нет');
                }

                return Column(
                  children: state.posts.map((post) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.person),
                        ),
                        title: Text(post.recipeTitle),
                        subtitle: Text('${post.userName}: ${post.text}'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UserProfileScreen(
                                userName: post.userName,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }).toList(),
                );
              }

              return const Text('Не удалось загрузить посты');
            },
          ),
        ],
      ),
    );
  }
}
