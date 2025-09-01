import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_app/features/home/data/db/db_helper.dart';
import 'package:food_app/features/home/data/models/meal_model.dart';

final mealsProvider = FutureProvider<List<Meal>>((ref) async {
    final db = DatabaseHelper.instance;
    return await db.getAllMeals();
  },
);
