import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/model_category.dart';
import '../models/model_meal.dart';

class MealService {
  Future<List<Category>> getCategories() async {
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
    );

    final data = json.decode(response.body);

    List<Category> categories = [];

    for (var category in data['categories']) {
      categories.add(Category.fromJson(category));
    }

    return categories;
  }

  Future<List<Meal>> getMeals(String category) async {
    final response = await http.get(
      Uri.parse(
        'https://www.themealdb.com/api/json/v1/1/filter.php?c=${Uri.encodeComponent(category)}',
      ),
    );

    final data = json.decode(response.body);

    List<Meal> meals = [];

    for (var meal in data['meals']) {
      meals.add(Meal.fromJson(meal));
    }

    return meals;
  }

  Future<List<Meal>> searchMeals(String query) async {
    final response = await http.get(
      Uri.parse(
        'https://www.themealdb.com/api/json/v1/1/search.php?s=${Uri.encodeComponent(query)}',
      ),
    );

    final data = json.decode(response.body);

    List<Meal> meals = [];

    if (data['meals'] != null) {
      for (var meal in data['meals']) {
        meals.add(Meal.fromJson(meal));
      }
    }

    return meals;
  }

  Future<Meal?> getMealDetails(String id) async {
    final response = await http.get(
      Uri.parse(
        'https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id',
      ),
    );

    final data = json.decode(response.body);

    if (data['meals'] != null) {
      return Meal.fromJson(data['meals'][0]);
    }

    return null;
  }

  Future<Meal?> getRandomMeal() async {
    final response = await http.get(
      Uri.parse(
        'https://www.themealdb.com/api/json/v1/1/random.php',
      ),
    );

    final data = json.decode(response.body);

    if (data['meals'] != null) {
      return Meal.fromJson(data['meals'][0]);
    }

    return null;
  }
}
