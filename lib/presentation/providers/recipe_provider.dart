import 'package:flutter/material.dart';

import '../../core/enums/api_state.dart';
import '../../core/urls.dart';
import '../../data/models/recipe_model.dart';
import '../../data/services/api_service.dart';

class RecipeProvider extends ChangeNotifier{

  ApiState _recipeState = ApiState.initial;
  ApiState _recipeByNameState = ApiState.initial;
  ApiState _randomRecipeSate = ApiState.initial;
  List<RecipeModel> _recipes = [];
  List<RecipeModel> _recipesByName =[];
  List<RecipeModel> _randomRecipes = [];
  String? _errorMessage;

  ApiState get recipeState => _recipeState;
  ApiState get recipeByNameState => _recipeByNameState;
  ApiState get randomRecipeState => _randomRecipeSate;
  List<RecipeModel> get recipes => _recipes;
  List<RecipeModel> get recipesByName => _recipesByName;
  List<RecipeModel> get randomRecipes => _randomRecipes;
  String? get errorMessage => _errorMessage;


  Future<void> getRecipesByCategory(String category) async {

    final String url = Urls.getRecipesByCategory(category);

    _recipeState = ApiState.isLoading;
    notifyListeners();

    final apiResponse = await ApiService.getRequest(url: url);

    if (apiResponse.isSuccess){

      _recipeState = ApiState.success;

      final List<dynamic> data = apiResponse.body['results'];

      _recipes = data.map(
        // e is the each element (map) of the list (list of maps) in each iteration
              (e) => RecipeModel.fromJson(e)
      ).toList();

      notifyListeners();

    } else {

      _recipeState = ApiState.error;
      _errorMessage = apiResponse.errorMessage;
      notifyListeners();

    }

  }

  Future<void> searchRecipesByName(String name) async {

    final String url = Urls.searchRecipesByName(name);

    _recipeByNameState = ApiState.isLoading;
    notifyListeners();

    final apiResponse = await ApiService.getRequest(url: url);

    if (apiResponse.isSuccess){

      _recipeByNameState = ApiState.success;

      final List<dynamic> data = apiResponse.body['results'];

      _recipesByName = data.map(
              (e) => RecipeModel.fromJson(e)
      ).toList();

      notifyListeners();

    } else {
      _recipeByNameState = ApiState.error;
      _errorMessage = apiResponse.errorMessage;
      notifyListeners();
    }

  }

  Future<void> getRandomRecipes() async {

    final String url = Urls.randoRecipes;

    _randomRecipeSate = ApiState.isLoading;
    notifyListeners();

    final apiResponse = await ApiService.getRequest(url: url);

    if (apiResponse.isSuccess){

      _randomRecipeSate = ApiState.success;

      final List<dynamic> data = apiResponse.body['recipes'];

      _randomRecipes = data.map(
              (e) => RecipeModel.fromJson(e)
      ).toList();

      notifyListeners();

    } else {

      _randomRecipeSate = ApiState.error;
      _errorMessage = apiResponse.errorMessage;
      notifyListeners();

    }


  }

  void clearSearchResults () {
    _recipesByName.clear();
    notifyListeners();
  }

}