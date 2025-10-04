import 'package:flutter/material.dart';
import 'package:meals_app/data_model.dart';
import 'package:meals_app/widgets/meal_data.dart';
import 'package:transparent_image/transparent_image.dart';

class MealsList extends StatelessWidget {
  const MealsList({super.key, required this.meal, required this.selectedmeal});
  final Meal meal;
  final void Function(BuildContext context, Meal meal) selectedmeal;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.all(12),
      clipBehavior: Clip.hardEdge,
      elevation: 5,
      child: InkWell(
        onTap: () {
          selectedmeal(context,meal);
        },
        child: Stack(
          children: [
            Hero(
              tag: meal.id,
              child: FadeInImage(
                placeholder: MemoryImage(kTransparentImage),
                image: NetworkImage(meal.imageUrl),
                fit: BoxFit.cover,
                height: 200,
                width: double.maxFinite,
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.black54,
                padding: EdgeInsets.all(8),
                child: Column(
                  children: [
                    Text(
                      (meal.title).toUpperCase(),
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MealData(
                          icon: Icons.hourglass_top_rounded,
                          label: '${meal.duration} min',
                        ),
                        SizedBox(width: 20),
                        MealData(
                          icon: Icons.local_dining_sharp,
                          label:
                              meal.complexity.name[0].toUpperCase() +
                              meal.complexity.name.substring(1),
                        ),
                        SizedBox(width: 20),
                        MealData(
                          icon: Icons.attach_money_sharp,
                          label:
                              meal.affordability.name[0].toUpperCase() +
                              meal.affordability.name.substring(1),
                        ),
                        SizedBox(width: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
