import 'package:flutter/material.dart';
import 'package:of22_recipe_book_app/presentation/providers/recipe_provider.dart';
import 'package:of22_recipe_book_app/presentation/screens/home_screen.dart';
import 'package:of22_recipe_book_app/presentation/screens/search_screen.dart';
import 'package:provider/provider.dart';

import 'core/app_theme.dart';

void main() {
  runApp(
      MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => RecipeProvider())
          ],
          child: const MyApp()
      )
  );
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  // This widget is the root of our application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Book',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      //home: const HomeScreen(),
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (context) => const HomeScreen(),
        SearchScreen.routeName: (context) => const SearchScreen(),
      },
    );
  }
}