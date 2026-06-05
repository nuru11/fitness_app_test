class MealCatalog {
  MealCatalog({required this.meals});

  final List<MealItem> meals;

  factory MealCatalog.fromJson(Map<String, dynamic> json) {
    final list = json['meals'] as List<dynamic>? ?? [];
    return MealCatalog(
      meals: list
          .map((e) => MealItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class MealItem {
  MealItem({
    required this.id,
    required this.name,
    required this.description,
    required this.ingredients,
    required this.tags,
    required this.calories,
    required this.proteinG,
    required this.image,
    this.mealType = 'Lunch',
  });

  final String id;
  final String name;
  final String description;
  final List<String> ingredients;
  final List<String> tags;
  final int calories;
  final int proteinG;
  final String image;
  final String mealType;

  factory MealItem.fromJson(Map<String, dynamic> json) {
    return MealItem(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      ingredients: (json['ingredients'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      calories: (json['calories'] as num?)?.toInt() ?? 0,
      proteinG: (json['proteinG'] as num?)?.toInt() ?? 0,
      image: json['image'] as String? ?? 'assets/img/m_1.png',
      mealType: json['mealType'] as String? ?? 'Lunch',
    );
  }

  bool matchesFilter(String? filterTag) {
    if (filterTag == null || filterTag == 'all') return true;
    return tags.map((t) => t.toLowerCase()).contains(filterTag.toLowerCase());
  }

  String get whyLine {
    if (tags.contains('high_protein')) {
      return 'High protein — great after strength training.';
    }
    if (tags.contains('vegan')) {
      return 'Plant-based — fits vegan days.';
    }
    if (tags.contains('fasting_friendly')) {
      return 'Fasting-friendly option for Orthodox fast seasons.';
    }
    return 'Balanced Habesha plate with local staples.';
  }
}
