import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';
import '../models/workout_record.dart';

class StorageService {
  static const String _keyProfile = 'user_profile';
  static const String _keyRecords = 'workout_records';

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    final data = {
      'name': profile.name,
      'weight': profile.weight,
      'muscle': profile.skeletalMuscleMass,
    };
    await prefs.setString(_keyProfile, json.encode(data));
  }

  Future<UserProfile?> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final str = prefs.getString(_keyProfile);
    if (str == null) return null;
    final data = json.decode(str);
    return UserProfile(
      name: data['name'],
      weight: data['weight'],
      skeletalMuscleMass: data['muscle'],
    );
  }

  Future<void> saveRecords(List<WorkoutRecord> records) async {
    final prefs = await SharedPreferences.getInstance();
    final list = records.map((r) => r.toJson()).toList();
    await prefs.setStringList(_keyRecords, list);
  }

  Future<List<WorkoutRecord>> loadRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_keyRecords);
    if (list == null) return [];
    return list.map((s) => WorkoutRecord.fromJson(s)).toList();
  }
}
