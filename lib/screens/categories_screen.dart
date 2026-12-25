import 'package:material_ui/material_ui.dart';

import '../models/meal_category.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/error_message.dart';
import 'meals_screen.dart';
import 'recipe_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final ApiService apiService = ApiService();

  List<MealCategory> allCategories = [];
  List<MealCategory> filteredCategories = [];
  bool isLoading = true;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });

    try {
      final categories = await apiService.getCategories();
      if (!mounted) return;
      setState(() {
        allCategories = categories;
        filteredCategories = categories;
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

  void searchCategories(String query) {
    List<MealCategory> result = [];
    for (var category in allCategories) {
      if (category.name.toLowerCase().contains(query.trim().toLowerCase())) {
        result.add(category);
      }
    }
    setState(() {
      filteredCategories = result;
    });
  }

  void openCategory(MealCategory category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MealsScreen(category: category.name),
      ),
    );
  }

  void openRandomRecipe() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RecipeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Recipes',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.icon(
              onPressed: openRandomRecipe,
              icon: const Icon(Icons.shuffle, size: 18),
              label: const Text('Random recipe'),
            ),
          ),
        ],
      ),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (hasError) {
      return ErrorMessage(onRetry: loadCategories);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Text(
            'What are we cooking today?',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          child: TextField(
            onChanged: searchCategories,
            decoration: const InputDecoration(
              hintText: 'Search categories...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
        ),
        Expanded(
          child: filteredCategories.isEmpty
              ? const Center(child: Text('No categories found'))
              : ListView.builder(
                  itemCount: filteredCategories.length,
                  itemBuilder: (context, index) {
                    final category = filteredCategories[index];
                    return CategoryCard(
                      category: category,
                      onTap: () => openCategory(category),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
