class WorkoutCatalog {
  WorkoutCatalog({required this.plans});

  final List<WorkoutPlan> plans;

  factory WorkoutCatalog.fromJson(Map<String, dynamic> json) {
    final list = json['plans'] as List<dynamic>? ?? [];
    return WorkoutCatalog(
      plans: list
          .map((e) => WorkoutPlan.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class WorkoutPlan {
  WorkoutPlan({
    required this.id,
    required this.name,
    required this.goalIndexes,
    required this.workouts,
  });

  final String id;
  final String name;
  final List<int> goalIndexes;
  final List<WorkoutTemplate> workouts;

  factory WorkoutPlan.fromJson(Map<String, dynamic> json) {
    return WorkoutPlan(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      goalIndexes: (json['goalIndexes'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          [],
      workouts: (json['workouts'] as List<dynamic>?)
              ?.map((e) => WorkoutTemplate.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class WorkoutTemplate {
  WorkoutTemplate({
    required this.id,
    required this.title,
    required this.image,
    required this.exercisesLabel,
    required this.timeLabel,
    required this.equipment,
    required this.exerciseSets,
    this.kcal = '200',
  });

  final String id;
  final String title;
  final String image;
  final String exercisesLabel;
  final String timeLabel;
  final String kcal;
  final List<Map<String, dynamic>> equipment;
  final List<Map<String, dynamic>> exerciseSets;

  factory WorkoutTemplate.fromJson(Map<String, dynamic> json) {
    return WorkoutTemplate(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      image: json['image'] as String? ?? 'assets/img/what_1.png',
      exercisesLabel: json['exercises'] as String? ?? '8 Exercises',
      timeLabel: json['time'] as String? ?? '25mins',
      kcal: json['kcal'] as String? ?? '200',
      equipment: (json['equipment'] as List<dynamic>?)
              ?.map((e) => Map<String, dynamic>.from(e as Map))
              .toList() ??
          [],
      exerciseSets: (json['exerciseSets'] as List<dynamic>?)
              ?.map((e) => Map<String, dynamic>.from(e as Map))
              .toList() ??
          [],
    );
  }

  /// Map shape expected by existing list rows and [WorkoutDetailView].
  Map<String, dynamic> toDisplayMap() {
    return {
      'id': id,
      'image': image,
      'title': title,
      'exercises': exercisesLabel,
      'time': timeLabel,
      'kcal': kcal,
      'equipment': equipment,
      'exerciseSets': exerciseSets,
    };
  }
}
