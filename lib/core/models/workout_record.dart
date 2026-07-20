import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/storage_service.dart';

class WorkoutRecord {
  final String date; // yyyy-MM-dd
  final String exerciseName;
  final double weight;
  final int sets;
  final int reps;
  final bool isGoal; // true if it's a planned goal, false if it's a completed record

  WorkoutRecord({
    required this.date,
    required this.exerciseName,
    required this.weight,
    required this.sets,
    required this.reps,
    this.isGoal = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'date': date,
      'exerciseName': exerciseName,
      'weight': weight,
      'sets': sets,
      'reps': reps,
      'isGoal': isGoal,
    };
  }

  factory WorkoutRecord.fromMap(Map<String, dynamic> map) {
    return WorkoutRecord(
      date: map['date'],
      exerciseName: map['exerciseName'],
      weight: (map['weight'] as num).toDouble(),
      sets: map['sets'],
      reps: map['reps'],
      isGoal: map['isGoal'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory WorkoutRecord.fromJson(String source) => WorkoutRecord.fromMap(json.decode(source));
}

class WorkoutRecordNotifier extends StateNotifier<List<WorkoutRecord>> {
  final StorageService _storage = StorageService();

  WorkoutRecordNotifier() : super([]) {
    _load();
  }

  Future<void> _load() async {
    state = await _storage.loadRecords();
  }

  void addRecord(WorkoutRecord record) {
    state = [...state, record];
    _storage.saveRecords(state);
  }

  void deleteRecord(WorkoutRecord record) {
    state = state.where((r) => r != record).toList();
    _storage.saveRecords(state);
  }

  List<WorkoutRecord> getRecordsByDate(String date, {bool? isGoal}) {
    return state.where((r) {
      bool dateMatch = r.date == date;
      if (isGoal == null) return dateMatch;
      return dateMatch && r.isGoal == isGoal;
    }).toList();
  }
}

final workoutRecordProvider = StateNotifierProvider<WorkoutRecordNotifier, List<WorkoutRecord>>((ref) {
  return WorkoutRecordNotifier();
});
