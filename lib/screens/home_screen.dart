import 'package:flutter/material.dart';
import '../models/model_category.dart';
import '../models/model_meal.dart';
import '../services/meal_service.dart';
import '../widgets/category_card.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final List<Category> _categories;
  bool _isLoading = true;
  String _searchText = '';

  Meal? _randomMeal;
  bool _isRandomLoading = true;

  final Color background = const Color(0xFFA7B9A1);
  final Color primary = const Color(0xFFBC5D3F);
  final Color darkGreen = const Color(0xFF18342A);
  final Color secondary = const Color(0xFF4A554E);
  final Color cream = const Color(0xFFFAF7F2);

  void _loadCategories() async {
    List<Category> categories = await MealService().getCategories();

    if (!mounted) return;

    setState(() {
      _categories = categories;
      _isLoading = false;
    });
  }

  void _loadRandomMeal() async {
    setState(() {
      _isRandomLoading = true;
    });

    Meal? meal = await MealService().getRandomMeal();

    if (!mounted) return;

    setState(() {
      _randomMeal = meal;
      _isRandomLoading = false;
    });
  }

  void _openRecipe(Meal meal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailsScreen(meal: meal),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _loadCategories();
    _loadRandomMeal();
  }

  @override
  Widget build(BuildContext context) {
    List<Category> filteredCategories = _isLoading
        ? []
        : _categories.where((category) {
      return category.strCategory
          .toLowerCase()
          .contains(_searchText.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        surfaceTintColor: background,
        leadingWidth: 190,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: ElevatedButton.icon(
            onPressed: _isRandomLoading ? null : _loadRandomMeal,
            icon: const Icon(Icons.shuffle, size: 18),
            label: const Text('Get Random Recipe'),
            style: ElevatedButton.styleFrom(
              backgroundColor: primary,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          color: background,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: cream,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: darkGreen.withOpacity(0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Recipe of the Day',
                        style: TextStyle(
                          color: darkGreen,
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Georgia',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Out of ideas for today\'s meal? Let us inspire you!',
                        style: TextStyle(
                          color: secondary,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (_isRandomLoading)
                        SizedBox(
                          height: 150,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: primary,
                            ),
                          ),
                        )
                      else if (_randomMeal != null) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.network(
                            _randomMeal!.strMealThumb,
                            width: double.infinity,
                            height: 170,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          _randomMeal!.strMeal,
                          style: TextStyle(
                            color: darkGreen,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Georgia',
                          ),
                        ),
                      ] else
                        Text(
                          'Recipe could not be loaded.',
                          style: TextStyle(
                            color: secondary,
                            fontSize: 14,
                          ),
                        ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _randomMeal == null || _isRandomLoading
                              ? null
                              : () => _openRecipe(_randomMeal!),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text('Get Recipe'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  onChanged: (value) {
                    setState(() {
                      _searchText = value;
                    });
                  },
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
                    fillColor: cream,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(
                        color: secondary.withOpacity(0.2),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(
                        color: secondary.withOpacity(0.2),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(
                        color: primary,
                        width: 1.5,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Find Categories',
                  style: TextStyle(
                    color: darkGreen,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Georgia',
                  ),
                ),
                const SizedBox(height: 12),
                _isLoading
                    ? Center(
                  child: CircularProgressIndicator(
                    color: darkGreen,
                  ),
                )
                    : Column(
                  children: filteredCategories.map((category) {
                    return CategoryCard(category: category);
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
