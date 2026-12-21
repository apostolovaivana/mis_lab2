import 'package:flutter/material.dart';
import '../models/model_category.dart';
import '../models/model_meal.dart';
import '../services/meal_service.dart';
import '../widgets/meal_card.dart';

class CategoryScreen extends StatefulWidget {
  final Category category;

  const CategoryScreen({
    super.key,
    required this.category,
  });

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  late List<Meal> _meals;
  List<Meal> _filteredMeals = [];
  bool _isLoading = true;
  String _searchText = '';

  final Color background = const Color(0xFFA7B9A1);
  final Color darkGreen = const Color(0xFF18342A);
  final Color secondary = const Color(0xFF4A554E);
  final Color primary = const Color(0xFFBC5D3F);

  void _loadMeals() async {
    List<Meal> meals =
    await MealService().getMeals(widget.category.strCategory);

    setState(() {
      _meals = meals;
      _filteredMeals = meals;
      _isLoading = false;
    });
  }

  void _searchMeals(String query) async {
    setState(() {
      _searchText = query;
    });

    if (query.isEmpty) {
      setState(() {
        _filteredMeals = _meals;
      });
      return;
    }

    List<Meal> searchedMeals =
    await MealService().searchMeals(query);

    if (!mounted || _searchText != query) {
      return;
    }

    setState(() {
      _filteredMeals = searchedMeals.where((meal) {
        return _meals.any((categoryMeal) {
          return categoryMeal.idMeal == meal.idMeal;
        });
      }).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        surfaceTintColor: background,
        elevation: 0,
        title: Text(
          widget.category.strCategory,
          style: TextStyle(
            color: darkGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: IconThemeData(
          color: darkGreen,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              onChanged: _searchMeals,
              style: TextStyle(
                color: darkGreen,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                hintText: 'Search for something yummy...',
                hintStyle: TextStyle(
                  color: secondary,
                  fontSize: 15,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: secondary,
                ),
                filled: true,
                fillColor: const Color(0xFFFAF7F2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 16,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _isLoading
                  ? Center(
                child: CircularProgressIndicator(
                  color: primary,
                ),
              )
                  : _filteredMeals.isEmpty
                  ? Center(
                child: Text(
                  'No meals found.',
                  style: TextStyle(
                    color: darkGreen,
                    fontSize: 16,
                  ),
                ),
              )
                  : GridView.builder(
                itemCount: _filteredMeals.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  return MealCard(
                    meal: _filteredMeals[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
