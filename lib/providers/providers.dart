import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/data_model.dart';

final mealsProvider = Provider((ref) {
  return dummyMeals;
});
