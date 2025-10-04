import 'package:flutter/material.dart';

class DrawerData extends StatelessWidget {
  const DrawerData({super.key, required this.onselectscreen});

  final void Function(String identifier) onselectscreen;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 5,
      child: Column(
        children: [
          DrawerHeader(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.onPrimary,
                  Theme.of(
                    context,
                  ).colorScheme.onPrimary.withValues(alpha: 0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.fastfood_sharp,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 20),
                Text(
                  'Cooking Up !!!',
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: Icon(
              Icons.restaurant,
              size: 30,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            title: Text(
              'Meals',

              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 24,
              ),
            ),
            iconColor: Colors.amber,
            onTap: () {
              onselectscreen('meals');
            },
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: Icon(
              Icons.settings_rounded,
              size: 30,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            title: Text(
              'Filters',
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 24,
              ),
            ),
            iconColor: Colors.amber,
            onTap: () {
              onselectscreen('filters');
            },
          ),
        ],
      ),
    );
  }
}
