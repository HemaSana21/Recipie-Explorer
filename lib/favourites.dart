import 'package:flutter/material.dart';
import 'package:screen_2/category_screen.dart';
import 'package:screen_2/home_screen.dart';
import 'package:screen_2/models/recipes.dart';

class Favourites extends StatelessWidget {
  final List<Recipe> recipes;
  const Favourites({super.key, required this.recipes});
  void onToggle(Recipe recipe, BuildContext context) {
    RecipeDetails.favorites.remove(recipe);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${recipe.title} removed from favorites',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color(0xFF4E342E),
      ),
    );

    (context as Element).markNeedsBuild();
  }

  @override
  Widget build(BuildContext context) {
    final favorites = RecipeDetails.favorites;

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: const Text(
          "Favorites",
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        backgroundColor: const Color(0xFF4E342E),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child:
            favorites.isEmpty
                ? const Center(child: Text("No favorites yet!"))
                : ListView.separated(
                  itemCount: favorites.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 20),
                  itemBuilder: (_, i) {
                    final r = favorites[i];
                    return Container(
                      height: 50,

                      color: const Color(0xFFD7CCC8),
                      child: ListTile(
                        tileColor: Colors.orange.shade50,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            r.imgurl1,
                            width: 90,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(r.title, style: TextStyle(fontSize: 18)),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Color(0xFF4E342E),
                          ),
                          onPressed: () => onToggle(r, context),
                        ),
                      ),
                    );
                  },
                ),
      ),
      bottomNavigationBar: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF4E342E),
                minimumSize: Size(200, 50),
              ),
              child: Text(
                'Back to Home Screen',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
