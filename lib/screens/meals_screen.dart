import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/api_service.dart';
import '../widgets/error_message.dart';
import '../widgets/meal_card.dart';
import 'recipe_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final ApiService apiService = ApiService();

  List<Meal> allMeals = [];
  List<Meal> filteredMeals = [];
  bool isLoading = true;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });

    try {
      final meals = await apiService.getMealsByCategory(widget.category);
      if (!mounted) return;
      setState(() {
        allMeals = meals;
        filteredMeals = meals;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        hasError = true;
        isLoading = false;
      });
    }
  }

  void searchMeals(String query) {
    List<Meal> result = [];
    for (var meal in allMeals) {
      if (meal.name.toLowerCase().contains(query.trim().toLowerCase())) {
        result.add(meal);
      }
    }
    setState(() {
      filteredMeals = result;
    });
  }

  void openRecipe(Meal meal) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RecipeScreen(mealId: meal.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.category,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (hasError) {
      return ErrorMessage(onRetry: loadMeals);
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: TextField(
            onChanged: searchMeals,
            decoration: const InputDecoration(
              hintText: 'Search meals...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        Expanded(
          child: filteredMeals.isEmpty
              ? const Center(child: Text('No meals found'))
              : GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.78,
                  ),
                  itemCount: filteredMeals.length,
                  itemBuilder: (context, index) {
                    final meal = filteredMeals[index];
                    return MealCard(meal: meal, onTap: () => openRecipe(meal));
                  },
                ),
        ),
      ],
    );
  }
}
