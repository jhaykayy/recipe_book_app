import 'package:flutter/material.dart';

void main() => runApp(const RecipeApp());

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Book',
      home: RecipeListScreen(),
    );
  }
}

class Recipe {
  final String title;
  final String image;
  final String ingredients;
  final String steps;

  Recipe(this.title, this.image, this.ingredients, this.steps);
}

class RecipeListScreen extends StatelessWidget {
  final List<Recipe> recipes = [
    Recipe("Spaghetti", "https://picsum.photos/200",
        "Pasta, Tomato Sauce, Cheese", "1. Boil pasta\n2. Add sauce\n3. Serve hot"),
    Recipe("Pancakes", "https://picsum.photos/201",
        "Flour, Eggs, Milk, Sugar", "1. Mix ingredients\n2. Fry on pan\n3. Serve with syrup"),
    Recipe("Salad", "https://picsum.photos/202",
        "Lettuce, Tomato, Cucumber", "1. Chop veggies\n2. Mix\n3. Add dressing"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recipe Book")),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Image.network(recipes[index].image, width: 50, height: 50, fit: BoxFit.cover),
              title: Text(recipes[index].title),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RecipeDetailScreen(recipe: recipes[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(recipe.image),
            const SizedBox(height: 10),
            Text("Ingredients:", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(recipe.ingredients),
            const SizedBox(height: 10),
            Text("Steps:", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(recipe.steps),
          ],
        ),
      ),
    );
  }
}
