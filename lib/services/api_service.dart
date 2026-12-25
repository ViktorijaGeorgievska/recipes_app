import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meal.dart';
import '../models/meal_category.dart';
import '../models/recipe.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http.get(Uri.parse('$baseUrl/$path'));

    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }
    return jsonDecode(response.body);
  }

  Future<List<MealCategory>> getCategories() async {
    final data = await _get('categories.php');

    List<MealCategory> categories = [];
    for (var item in data['categories']) {
      categories.add(MealCategory.fromJson(item));
    }
    return categories;
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final data = await _get(
      'filter.php?c=${Uri.encodeQueryComponent(category)}',
    );

    List<Meal> meals = [];
    for (var item in data['meals'] ?? []) {
      meals.add(Meal.fromJson(item));
    }
    return meals;
  }

  Future<List<Meal>> searchMeals(String query, String category) async {
    final data = await _get('search.php?s=${Uri.encodeQueryComponent(query)}');

    List<Meal> meals = [];
    for (var item in data['meals'] ?? []) {
      if (item['strCategory'] == category) {
        meals.add(Meal.fromJson(item));
      }
    }
    return meals;
  }

  Future<Recipe> getRecipe(String id) async {
    final data = await _get('lookup.php?i=$id');
    return Recipe.fromJson(data['meals'][0]);
  }

  Future<Recipe> getRandomRecipe() async {
    final data = await _get('random.php');
    return Recipe.fromJson(data['meals'][0]);
  }
}
