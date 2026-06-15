import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe.dart';

class RecipeApiService {
  static const String apiKey = 'YOUR_SPOONACULAR_API_KEY';

  Future<List<Recipe>> fetchRecipes() async {
    if (apiKey == 'YOUR_SPOONACULAR_API_KEY') {
      return _fakeRecipes();
    }

    final uri = Uri.parse(
      'https://api.spoonacular.com/recipes/complexSearch'
      '?query=pasta&number=10&addRecipeInformation=true&apiKey=$apiKey',
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      return _fakeRecipes();
    }

    final data = jsonDecode(response.body);
    final List results = data['results'] ?? [];

    return results.map((json) => Recipe.fromJson(json)).toList();
  }

  List<Recipe> _fakeRecipes() {
    return [
      Recipe(
        id: 1,
        title: 'Паста с томатным соусом',
        image: 'https://spoonacular.com/recipeImages/654959-556x370.jpg',
        readyInMinutes: 25,
      ),
      Recipe(
        id: 2,
        title: 'Овощной салат',
        image: 'https://spoonacular.com/recipeImages/716426-556x370.jpg',
        readyInMinutes: 15,
      ),
      Recipe(
        id: 3,
        title: 'Курица с рисом',
        image: 'https://spoonacular.com/recipeImages/641803-556x370.jpg',
        readyInMinutes: 40,
      ),
    ];
  }
}