import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/recipe_api_service.dart';
import 'recipes_event.dart';
import 'recipes_state.dart';

class RecipesBloc extends Bloc<RecipesEvent, RecipesState> {
  final RecipeApiService apiService;

  RecipesBloc(this.apiService) : super(RecipesInitial()) {
    on<LoadRecipesEvent>(_loadRecipes);
  }

  Future<void> _loadRecipes(
    LoadRecipesEvent event,
    Emitter<RecipesState> emit,
  ) async {
    emit(RecipesLoading());

    try {
      final recipes = await apiService.fetchRecipes();
      emit(RecipesLoaded(recipes));
    } catch (e) {
      emit(RecipesError('Ошибка загрузки рецептов'));
    }
  }
}