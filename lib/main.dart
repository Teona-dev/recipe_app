import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/posts/posts_bloc.dart';
import 'blocs/posts/posts_event.dart';
import 'blocs/profile/profile_cubit.dart';
import 'blocs/recipes/recipes_bloc.dart';
import 'blocs/recipes/recipes_event.dart';
import 'firebase_options.dart';
import 'screens/main_screen.dart';
import 'services/local_storage_service.dart';
import 'services/post_service.dart';
import 'services/recipe_api_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final localStorage = LocalStorageService();
  await localStorage.init();

  runApp(
    RecipeApp(
      localStorage: localStorage,
    ),
  );
}

class RecipeApp extends StatelessWidget {
  final LocalStorageService localStorage;

  const RecipeApp({
    super.key,
    required this.localStorage,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => RecipesBloc(
            RecipeApiService(),
          )..add(LoadRecipesEvent()),
        ),
        BlocProvider(
          create: (_) => PostsBloc(
            PostService(),
          )..add(LoadPostsEvent()),
        ),
        BlocProvider(
          create: (_) => ProfileCubit(
            localStorage,
          )..loadProfile(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Recipe App',
        theme: ThemeData(
          colorSchemeSeed: Colors.orange,
          useMaterial3: true,
        ),
        home: const MainScreen(),
      ),
    );
  }
}
