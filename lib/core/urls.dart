class Urls {

  const Urls._();

  static const String baseUrl = 'https://api.spoonacular.com/recipes';
  static const String profileImageUrl =
      'https://images.stockcake.com/public/e/7/1/e71ca2d8-cda0-461f-9d70-1e3c0dcb2d3f_large/handsome-man-portrait-stockcake.jpg';

  static String getRecipesByCategory(String category) => '$baseUrl/complexSearch?cuisine=$category';

  static String searchRecipesByName(String name) => '$baseUrl/complexSearch?query=$name';

  static String getRecipeDetails(int id) => '$baseUrl/$id/information';

  static const String randoRecipes = '$baseUrl/random?number=6';

}