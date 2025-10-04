import 'package:flutter/material.dart';
import 'package:meals_app/data_model.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({
    super.key,
    required this.category,
    required this.selectedCategory,
  });
  final Category category;
  final void Function() selectedCategory;

  @override
  Widget build(BuildContext context) {
    final darktheme =
        MediaQuery.of(context).platformBrightness == Brightness.light;
    return InkWell(
      onTap: selectedCategory,
      splashColor: Theme.of(context).primaryColor,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [category.color, category.color.withAlpha(80)],
            begin: darktheme ? Alignment.topLeft : Alignment.bottomRight,
            end: darktheme ? Alignment.bottomRight : Alignment.topLeft,
          ),
          borderRadius: BorderRadius.circular(13),
          //border: BoxBorder.all(color: category.color, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 8,
              spreadRadius: 2,
              offset: const Offset(5, 8),
            ),
          ],
        ),
        child: Align(
          alignment: Alignment.topLeft,
          child: Text(
            category.title,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontSize: 18,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
