import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:of22_recipe_book_app/presentation/providers/recipe_provider.dart';
import 'package:of22_recipe_book_app/presentation/screens/search_screen.dart';
import 'package:of22_recipe_book_app/presentation/widgets/recipe_card.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../core/app_strings.dart';
import '../../core/enums/api_state.dart';
import '../widgets/category_card.dart';

class HomeScreen extends StatefulWidget{

  static const String routeName = '/home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  void initState(){
    super.initState();

   WidgetsFlutterBinding.ensureInitialized().addPostFrameCallback(
           (_) => fetchRecipe()
   );

  }

  Future<void> fetchRecipe() async {

    final String category = AppStrings.recipeCategories[0];

    final RecipeProvider recipeProvider = context.read<RecipeProvider>();

    Future.wait([
      recipeProvider.getRecipesByCategory(category),
      recipeProvider.getRandomRecipes()
    ]);

  }

  @override
  Widget build(BuildContext context) {
    
    final RecipeProvider recipeProvider = context.watch<RecipeProvider>();

    return Scaffold(

      backgroundColor: AppColors.surface,

      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(AppStrings.appBar, style: TextStyle(fontWeight: .w600, fontSize: 18),),
            const Text(AppStrings.welcomeBack + AppStrings.letsCook, style: TextStyle(fontWeight: .w400, fontSize: 15),)
          ],
        ),
        leading: Padding(
          padding: const EdgeInsets.all(6.0),
          child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: CachedNetworkImage(imageUrl: AppStrings.profileImageUrl)
          ),
        ),
        actions: [
          IconButton(
              onPressed: () => Navigator.pushNamed(context, SearchScreen.routeName),
              icon: Icon(Icons.search)
          ),
          IconButton(
              onPressed: (){},
              icon: Icon(Icons.favorite_border)
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(AppStrings.categories, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            CategoryCard(
                initialValue: AppStrings.recipeCategories[0],
                onTap: (int index)  {
                  context.read<RecipeProvider>().getRecipesByCategory(AppStrings.recipeCategories[index]);
                }
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 200,
              child: Consumer<RecipeProvider>(
                builder: (context, provider, child) {
                  if (provider.recipeState == ApiState.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (provider.recipes.isEmpty) {
                    return const Center(child: Text('No recipes found'));
                  }
                  return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      clipBehavior: Clip.none,
                      itemCount: recipeProvider.recipes.length,
                      itemBuilder: (BuildContext context, int index){

                        final recipe = recipeProvider.recipes[index];

                        return RecipeCard(recipe: recipe);
                      }
                  );
                }
              ),
            ),
            const SizedBox(height: 5),
            const Text(AppStrings.exploreRecipes, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
            const SizedBox(height: 5,),
            Expanded(
              child: Consumer<RecipeProvider>(
                builder: (context, provider, child) {
                  if (provider.randomRecipeState == ApiState.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (provider.randomRecipes.isEmpty) {
                    return const Center(child: Text('No recipes found'));
                  }
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListView.builder(

                      itemCount: provider.randomRecipes.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 10, bottom: 10),
                          child: Column(
                            children: [
                              ListTile(
                                leading: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: CachedNetworkImage(
                                    imageUrl: provider.randomRecipes[index].image,
                                    height: 78,
                                    width: 60,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                title: Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Text(provider.randomRecipes[index].title),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: AppColors.starColor,
                                          size: 14,
                                        ),
                                        Text(
                                          '4.5',
                                          style: TextStyle(color: Colors.black),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                trailing: Icon(
                                  Icons.bookmark_add,
                                  size: 25,
                                  color: AppColors.primary,
                                ),
                              ),
                              Divider(color: AppColors.grey200, thickness: 1),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            
          ],
        ),
      ),

    );

  }


}