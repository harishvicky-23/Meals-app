import 'package:flutter/material.dart';
import 'package:meals_app/screens/category_page.dart';
import 'package:meals_app/screens/filter_page.dart';
import 'package:meals_app/screens/meals_page.dart';
import 'package:meals_app/data_model.dart';
import 'package:meals_app/widgets/drawer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/providers/fav_provider.dart';
import 'package:meals_app/providers/filter_provider.dart';

const kInitialFilters = {
  Filter.gluttonFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan: false,
};

class Tabscreen extends ConsumerStatefulWidget {
  const Tabscreen({super.key});

  @override
  ConsumerState<Tabscreen> createState() {
    return _Tabscreen();
  }
}

class _Tabscreen extends ConsumerState<Tabscreen> {
  int _selectedPageIndex = 0;
  // ignore: non_constant_identifier_names

  void _selectPage(index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  void _onselectscreen(String identifier) async {
    Navigator.pop(context);
    if (identifier == 'filters') {
      await Navigator.push<Map<Filter, bool>>(
        context,
        MaterialPageRoute(
          builder: (ctx) {
            return FilterPage();
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final availablemeals = ref.watch(filtermealsProvider);
    Widget activePage = HomePage(availablelist: availablemeals);
    var activePagetitle = 'MEALS - APP';
    if (_selectedPageIndex == 1) {
      // ignore: non_constant_identifier_names
      final FavMeals = ref.watch(favMeals);
      activePage = MealsPage(meals: FavMeals);
      activePagetitle = 'Favorites';
    }
    return Scaffold(
      drawer: DrawerData(onselectscreen: _onselectscreen),
      appBar: AppBar(title: Text(activePagetitle), centerTitle: true),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        currentIndex: _selectedPageIndex,
        selectedItemColor: Colors.amber,
        unselectedItemColor: const Color.fromARGB(255, 119, 140, 255),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_rate_outlined),
            label: 'Favourites',
          ),
        ],
      ),
    );
  }
}
