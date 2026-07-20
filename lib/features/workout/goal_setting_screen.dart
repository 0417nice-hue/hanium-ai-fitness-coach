import 'package:flutter/material.dart';
import 'models/workout_goal.dart';
import 'workout_screen.dart';

class GoalSettingScreen extends StatefulWidget {
  final String exerciseName;
  final bool sensorBypassMode;

  const GoalSettingScreen({
    super.key,
    required this.exerciseName,
    this.sensorBypassMode = false,
  });

  @override
  State<GoalSettingScreen> createState() => _GoalSettingScreenState();
}

class _GoalSettingScreenState extends State<GoalSettingScreen> {
  int _sets = 1;
  int _reps = 5;
  int _calibrationReps = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Set your goal", style: Theme.of(context).textTheme.displayLarge),
            const SizedBox(height: 8),
            Text(widget.exerciseName, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 48),
            _buildCounter("Sets", _sets, (val) => setState(() => _sets = val)),
            const SizedBox(height: 32),
            _buildCounter("Reps", _reps, (val) => setState(() => _reps = val)),
            const SizedBox(height: 32),
            _buildCounter(
              "기준 동작 기록 횟수",
              _calibrationReps,
              (val) => setState(() => _calibrationReps = val),
            ),
            const Spacer(),
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WorkoutScreen(
                      goal: WorkoutGoal(
                        exerciseName: widget.exerciseName,
                        sets: _sets,
                        repsPerSet: _reps,
                        calibrationReps: _calibrationReps,
                        sensorBypassMode: widget.sensorBypassMode,
                      ),
                    ),
                  ),
                );
              },
              child: const Text("START WORKOUT"),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCounter(String label, int value, Function(int) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blue)),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton.filledTonal(
              onPressed: value > 1 ? () => onChanged(value - 1) : null,
              icon: const Icon(Icons.remove_rounded),
            ),
            Text("$value", style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
            IconButton.filledTonal(
              onPressed: () => onChanged(value + 1),
              icon: const Icon(Icons.add_rounded),
            ),
          ],
        ),
      ],
    );
  }
}
