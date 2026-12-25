import 'ingredient.dart';

class Recipe {
  final String id;
  final String name;
  final String image;
  final String instructions;
  final String youtubeLink;
  final List<Ingredient> ingredients;

  Recipe({
    required this.id,
    required this.name,
    required this.image,
    required this.instructions,
    required this.youtubeLink,
    required this.ingredients,
  });

  Recipe.fromJson(Map<String, dynamic> json)
    : id = json['idMeal'],
      name = json['strMeal'],
      image = json['strMealThumb'] ?? '',
      instructions = json['strInstructions'] ?? '',
      youtubeLink = json['strYoutube'] ?? '',
      ingredients = _readIngredients(json);

  static List<Ingredient> _readIngredients(Map<String, dynamic> json) {
    List<Ingredient> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      String name = (json['strIngredient$i'] ?? '').trim();
      String measure = (json['strMeasure$i'] ?? '').trim();

      if (name.isNotEmpty) {
        ingredients.add(Ingredient(name: name, measure: measure));
      }
    }
    return ingredients;
  }
}
