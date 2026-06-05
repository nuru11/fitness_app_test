import 'dart:convert';

import 'package:fitness/data/models/meal_catalog.dart';
import 'package:fitness/data/models/user_profile.dart';
import 'package:fitness/data/models/workout_catalog.dart';
import 'package:flutter/services.dart' show rootBundle;

class CatalogRepository {
  CatalogRepository._();
  static final CatalogRepository instance = CatalogRepository._();

  WorkoutCatalog? _workouts;
  MealCatalog? _meals;

  Future<WorkoutCatalog> loadWorkouts() async {
    if (_workouts != null) return _workouts!;
    final raw = await rootBundle.loadString('assets/data/workout_plans.json');
    _workouts = WorkoutCatalog.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
    return _workouts!;
  }

  Future<MealCatalog> loadMeals() async {
    if (_meals != null) return _meals!;
    final raw = await rootBundle.loadString('assets/data/meals_et.json');
    _meals = MealCatalog.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    return _meals!;
  }

  /// Picks the first plan whose [goalIndexes] contains [profile.goalIndex].
  Future<WorkoutPlan?> planForProfile(UserProfile profile) async {
    final cat = await loadWorkouts();
    for (final p in cat.plans) {
      if (p.goalIndexes.contains(profile.goalIndex)) return p;
    }
    return cat.plans.isNotEmpty ? cat.plans.first : null;
  }
}
