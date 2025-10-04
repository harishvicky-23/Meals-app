import 'package:flutter/material.dart';
import 'package:meals_app/data_model.dart';
import 'package:meals_app/widgets/category_grid.dart';
import 'package:meals_app/screens/meals_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.availablelist});
  final List<Meal> availablelist;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      lowerBound: 0,
      upperBound: 1,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onselectcategory(BuildContext context, Category category) {
    var filteredmeals = widget.availablelist
        .where((meal) => meal.categories.contains(category.id))
        .toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (ctx) =>
            MealsPage(title: category.title, meals: filteredmeals),
      ),
    );
  }

  @override
  Widget build(context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: AnimatedBuilder(
        animation: _animationController,
        child: GridView(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 3 / 2,
            crossAxisSpacing: 25,
            mainAxisSpacing: 25,
          ),
          children: [
            ...availableCategories.map((data) {
              return CategoryGrid(
                category: data,
                selectedCategory: () {
                  _onselectcategory(context, data);
                },
              );
            }),
          ],
        ),
        builder: (context, child) => SlideTransition(
          position: Tween(begin: Offset(0, 0.3), end: Offset(0, 0)).animate(
            CurvedAnimation(
              parent: _animationController,
              curve: Curves.easeInOut,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
