class UserProfile {
  UserProfile({
    this.goalIndex = 0,
    this.activityLevel = 'beginner',
    this.hasDumbbells = false,
    this.hasResistanceBand = false,
    this.displayName = 'Friend',
    this.isSetupComplete = false,
    Set<String>? dietaryPreferences,
  }) : dietaryPreferences = dietaryPreferences ?? {};

  final int goalIndex;
  final String activityLevel;
  final bool hasDumbbells;
  final bool hasResistanceBand;
  final String displayName;
  final bool isSetupComplete;
  final Set<String> dietaryPreferences;

  UserProfile copyWith({
    int? goalIndex,
    String? activityLevel,
    bool? hasDumbbells,
    bool? hasResistanceBand,
    String? displayName,
    bool? isSetupComplete,
    Set<String>? dietaryPreferences,
  }) {
    return UserProfile(
      goalIndex: goalIndex ?? this.goalIndex,
      activityLevel: activityLevel ?? this.activityLevel,
      hasDumbbells: hasDumbbells ?? this.hasDumbbells,
      hasResistanceBand: hasResistanceBand ?? this.hasResistanceBand,
      displayName: displayName ?? this.displayName,
      isSetupComplete: isSetupComplete ?? this.isSetupComplete,
      dietaryPreferences: dietaryPreferences ?? this.dietaryPreferences,
    );
  }

  Map<String, dynamic> toJson() => {
        'goalIndex': goalIndex,
        'activityLevel': activityLevel,
        'hasDumbbells': hasDumbbells,
        'hasResistanceBand': hasResistanceBand,
        'displayName': displayName,
        'isSetupComplete': isSetupComplete,
        'dietaryPreferences': dietaryPreferences.toList(),
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      goalIndex: (json['goalIndex'] as num?)?.toInt() ?? 0,
      activityLevel: json['activityLevel'] as String? ?? 'beginner',
      hasDumbbells: json['hasDumbbells'] as bool? ?? false,
      hasResistanceBand: json['hasResistanceBand'] as bool? ?? false,
      displayName: json['displayName'] as String? ?? 'Friend',
      isSetupComplete: json['isSetupComplete'] as bool? ?? false,
      dietaryPreferences: (json['dietaryPreferences'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toSet() ??
          {},
    );
  }
}
