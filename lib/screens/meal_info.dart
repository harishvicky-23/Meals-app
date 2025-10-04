import 'package:flutter/material.dart';
import 'package:meals_app/data_model.dart';
import 'package:meals_app/providers/fav_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MealInfo extends ConsumerWidget {
  const MealInfo({super.key, required this.mealdetails});
  final Meal mealdetails;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favouriteMeal = ref.watch(favMeals);
    final isFav = favouriteMeal.contains(mealdetails);
    return Scaffold(
      appBar: AppBar(
        title: Text(mealdetails.title),
        actions: [
          IconButton(
            onPressed: () {
              final wasAdded = ref
                  .read(favMeals.notifier)
                  .toggleFavMeal(mealdetails);
              ScaffoldMessenger.of(context).clearMaterialBanners();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  duration: Duration(seconds: 2),
                  content: Text(
                    wasAdded
                        ? 'Meal added as Favourite'
                        : 'Meal removed from Favourites',
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                  showCloseIcon: true,
                  elevation: 10,
                ),
              );
            },
            icon: AnimatedSwitcher(
              duration: Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return RotationTransition(
                  turns: Tween(begin: 0.5, end: 1.0).animate(animation),
                  child: ScaleTransition(scale: animation, child: child),
                );
              },
              child: Icon(
                isFav ? Icons.star : Icons.star_border,
                color: Colors.amber[300],
                key: ValueKey(isFav),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            Hero(
              tag: mealdetails.id,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: Image.network(
                  mealdetails.imageUrl,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              'Ingrediants',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            for (final ingrediant in mealdetails.ingredients)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 3,
                ),
                child: Text(
                  ingrediant,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            const SizedBox(height: 20),
            Text(
              'Steps',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            for (final step in mealdetails.steps)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 3,
                ),
                child: Text(
                  step,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
