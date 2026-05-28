import 'package:flutter/material.dart';
import 'recipe_model.dart';

class DetailScreen extends StatelessWidget {

  final Recipe recipe;

  const DetailScreen({
    super.key,
    required this.recipe,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(recipe.name),
      ),

      body: SingleChildScrollView(

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

          Image.network(recipe.image),


            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                recipe.category,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                recipe.instructions,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}