class Meal {
  String idMeal;
  String strMeal;
  String strMealThumb;
  String strInstructions;
  String? strYoutube;
  List<String> ingredients;

  Meal({
    required this.idMeal,
    required this.strMeal,
    required this.strMealThumb,
    this.strInstructions = '',
    this.strYoutube,
    this.ingredients = const [],
  });

  Meal.fromJson(Map<String, dynamic> data)
      : idMeal = data['idMeal'] ?? '',
        strMeal = data['strMeal'] ?? '',
        strMealThumb = data['strMealThumb'] ?? '',
        strInstructions = data['strInstructions'] ?? '',
        strYoutube = data['strYoutube'],
        ingredients = List.generate(20, (index) {
          String ingredient = data['strIngredient${index + 1}'] ?? '';
          String measure = data['strMeasure${index + 1}'] ?? '';

          if (ingredient.trim().isEmpty) {
            return '';
          }

          return '${measure.trim()} ${ingredient.trim()}'.trim();
        }).where((ingredient) => ingredient.isNotEmpty).toList();
}
