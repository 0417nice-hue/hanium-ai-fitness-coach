class WorkoutGoal {
  final String exerciseName;
  final int sets;
  final int repsPerSet;
  final int calibrationReps;
  final bool sensorBypassMode;

  WorkoutGoal({
    required this.exerciseName,
    required this.sets,
    required this.repsPerSet,
    required this.calibrationReps,
    this.sensorBypassMode = false,
  });

  int get totalReps => sets * repsPerSet;
}
