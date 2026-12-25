import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import '../services/api_service.dart';
import '../widgets/error_message.dart';
import '../widgets/recipe_details.dart';

class RecipeScreen extends StatefulWidget {
  final String? mealId;

  const RecipeScreen({super.key, this.mealId});

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  final ApiService apiService = ApiService();

  Recipe? recipe;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    loadRecipe();
  }

  Future<void> loadRecipe() async {
    setState(() {
      recipe = null;
      hasError = false;
    });

    try {
      final mealId = widget.mealId;
      Recipe result;
      if (mealId == null) {
        result = await apiService.getRandomRecipe();
      } else {
        result = await apiService.getRecipe(mealId);
      }

      if (!mounted) return;
      setState(() {
        recipe = result;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.mealId == null ? 'Recipe of the day' : 'Recipe',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    if (hasError) {
      return ErrorMessage(onRetry: loadRecipe);
    }
    if (recipe == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return RecipeDetails(recipe: recipe!);
  }
}
