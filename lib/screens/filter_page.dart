import 'package:flutter/material.dart';
import 'package:meals_app/data_model.dart';
import 'package:meals_app/providers/filter_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FilterPage extends ConsumerWidget {
  FilterPage({super.key});

  final entrieslist = filtercontent.entries.toList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilters = ref.watch(filterProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Filters')),
      body: Column(
        children: [
          SwitchListTile(
            title: Text(
              entrieslist[0].key,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            subtitle: Text(
              entrieslist[0].value,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            activeColor: Theme.of(context).colorScheme.tertiary,
            contentPadding: const EdgeInsets.only(
              left: 15,
              right: 15,
              bottom: 8,
            ),
            value: activeFilters[Filter.gluttonFree] ?? false,
            onChanged: (newvalue) {
              ref
                  .read(filterProvider.notifier)
                  .setFilter(Filter.gluttonFree, newvalue);
            },
          ),
          const SizedBox(height: 20),
          SwitchListTile(
            title: Text(
              entrieslist[1].key,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            subtitle: Text(
              entrieslist[1].value,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            activeColor: Theme.of(context).colorScheme.tertiary,
            contentPadding: const EdgeInsets.only(
              left: 15,
              right: 15,
              bottom: 8,
            ),
            value: activeFilters[Filter.lactoseFree] ?? false,
            onChanged: (newvalue) {
              ref
                  .read(filterProvider.notifier)
                  .setFilter(Filter.lactoseFree, newvalue);
            },
          ),
          const SizedBox(height: 20),
          SwitchListTile(
            title: Text(
              entrieslist[2].key,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            subtitle: Text(
              entrieslist[2].value,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            activeColor: Theme.of(context).colorScheme.tertiary,
            contentPadding: const EdgeInsets.only(
              left: 15,
              right: 15,
              bottom: 8,
            ),
            value: activeFilters[Filter.vegetarian] ?? false,
            onChanged: (newvalue) {
              ref
                  .read(filterProvider.notifier)
                  .setFilter(Filter.vegetarian, newvalue);
            },
          ),
          const SizedBox(height: 20),
          SwitchListTile(
            title: Text(
              entrieslist[3].key,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            subtitle: Text(
              entrieslist[3].value,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            activeColor: Theme.of(context).colorScheme.tertiary,
            contentPadding: const EdgeInsets.only(
              left: 15,
              right: 15,
              bottom: 8,
            ),
            value: activeFilters[Filter.vegan] ?? false,
            onChanged: (newvalue) {
              ref
                  .read(filterProvider.notifier)
                  .setFilter(Filter.vegan, newvalue);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
