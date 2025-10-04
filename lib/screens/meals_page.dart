import 'package:flutter/material.dart';
import 'package:meals_app/data_model.dart';
import 'package:meals_app/screens/meal_info.dart';
import 'package:meals_app/widgets/meals_list.dart';

class MealsPage extends StatelessWidget {
  const MealsPage({super.key, this.title, required this.meals});
  final String? title;
  final List<Meal> meals;

  void _onselectedmeal(BuildContext context, Meal meal) {
    //Navigator.of(context).pop();
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (ctx) => MealInfo(mealdetails: meal)));
  }

  @override
  Widget build(BuildContext context) {
    final bool hasMeals = meals.isNotEmpty;

    Widget bodyContent;
    if (hasMeals) {
      bodyContent = ListView.builder(
        itemCount: meals.length,
        itemBuilder: (context, idx) {
          return MealsList(
            meal: meals[idx],
            selectedmeal: (ctx, meal) => _onselectedmeal(ctx, meal),
          );
        },
      );
    } else {
      bodyContent = Center(
        child: Text(
          "No Meals Available for the Category $title !!",
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    return Scaffold(
      appBar: title != null
          ? AppBar(title: Text(title!), centerTitle: true)
          : null,
      body: bodyContent,
    );
  }
}
