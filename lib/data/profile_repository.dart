import 'dart:convert';

import 'package:fitness/data/models/user_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileRepository {
  ProfileRepository._();
  static final ProfileRepository instance = ProfileRepository._();

  static const _keyProfile = 'fithabesha_profile_json';

  UserProfile _profile = UserProfile();
  UserProfile get profile => _profile;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyProfile);
    if (raw == null || raw.isEmpty) {
      _profile = UserProfile();
      return;
    }
    try {
      _profile = UserProfile.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (_) {
      _profile = UserProfile();
    }
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyProfile, jsonEncode(_profile.toJson()));
  }

  Future<void> updateGoal(int goalIndex) async {
    _profile = _profile.copyWith(goalIndex: goalIndex);
    await save();
  }

  Future<void> completeSetup({String? displayName}) async {
    _profile = _profile.copyWith(
      isSetupComplete: true,
      displayName: displayName ?? _profile.displayName,
    );
    await save();
  }

  Future<void> updatePreferences({
    String? activityLevel,
    bool? hasDumbbells,
    bool? hasResistanceBand,
    Set<String>? dietaryPreferences,
  }) async {
    _profile = _profile.copyWith(
      activityLevel: activityLevel,
      hasDumbbells: hasDumbbells,
      hasResistanceBand: hasResistanceBand,
      dietaryPreferences: dietaryPreferences,
    );
    await save();
  }

  Future<void> resetForTesting() async {
    _profile = UserProfile();
    await save();
  }
}
