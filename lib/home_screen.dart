import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'recipe_model.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<Recipe> recipes = [];
  List<Recipe> filteredRecipes = [];

  @override
  void initState() {
    super.initState();
    fetchRecipes();
  }

  Future<void> fetchRecipes() async {

    final url = Uri.parse(
      'https://www.themealdb.com/api/json/v1/1/search.php?s='
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      final meals = data['meals'];

      recipes = meals
          .map<Recipe>((json) => Recipe.fromJson(json))
          .toList();

      filteredRecipes = recipes;

      setState(() {});
    }
  }

  void searchRecipe(String query) {

    filteredRecipes = recipes.where((recipe) {

      return recipe.name
          .toLowerCase()
          .contains(query.toLowerCase());

    }).toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Recipe App'),
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search recipe...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: searchRecipe,
            ),
          ),

          Expanded(
            child: ListView.builder(

              itemCount: filteredRecipes.length,

              itemBuilder: (context, index) {

                final recipe = filteredRecipes[index];

                return Card(

                  margin: const EdgeInsets.all(10),

                  child: ListTile(

                 leading: Image.network(
                      recipe.image,
                      width: 60,
                      fit: BoxFit.cover,
                    ),

                    title: Text(recipe.name),

                    subtitle: Text(recipe.category),

                    onTap: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DetailScreen(recipe: recipe),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}