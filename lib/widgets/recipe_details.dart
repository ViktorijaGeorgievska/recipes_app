import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe.dart';

class RecipeDetails extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetails({super.key, required this.recipe});

  Future<void> openYoutube(BuildContext context) async {
    bool opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(recipe.youtubeLink),
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      opened = false;
    }

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not open the link')));
    }
  }

  @override
  Widget build(BuildContext context) {
    const titleStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.network(
              recipe.image,
              width: double.infinity,
              height: 280,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                height: 280,
                child: Center(child: Icon(Icons.restaurant, size: 80)),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            recipe.name,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Text('Ingredients (${recipe.ingredients.length})', style: titleStyle),
          const SizedBox(height: 8),
          for (var ingredient in recipe.ingredients) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    size: 20,
                    color: Color(0xFFE07A3F),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(ingredient.name)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      ingredient.measure,
                      textAlign: TextAlign.end,
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFEFE3D8)),
          ],
          const SizedBox(height: 24),
          const Text('Instructions', style: titleStyle),
          const SizedBox(height: 8),
          Text(
            recipe.instructions,
            style: const TextStyle(fontSize: 15, height: 1.6),
          ),
          if (recipe.youtubeLink.isNotEmpty) ...[
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton.icon(
                onPressed: () => openYoutube(context),
                icon: const Icon(Icons.play_circle),
                label: const Text('Watch on YouTube'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
