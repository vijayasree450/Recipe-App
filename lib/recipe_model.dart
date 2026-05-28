class Recipe {

  final String name;
  final String image;
  final String category;
  final String instructions;

  Recipe({
    required this.name,
    required this.image,
    required this.category,
    required this.instructions,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {

    return Recipe(

      name: json['strMeal'],

      image: json['strMealThumb'],

      category: json['strCategory'],

      instructions: json['strInstructions'],
    );
  }
}