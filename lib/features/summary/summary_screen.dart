import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {
  final String exerciseName;
  final int totalReps;
  final double averageAccuracy;

  const SummaryScreen({
    super.key,
    required this.exerciseName,
    required this.totalReps,
    required this.averageAccuracy,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle_rounded, color: Colors.green, size: 80),
              const SizedBox(height: 24),
              Text("Workout Complete!", style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28)),
              const SizedBox(height: 8),
              Text(exerciseName, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 48),
              Row(
                children: [
                  _buildResultCard(context, "Total Reps", "$totalReps", Colors.blue),
                  const SizedBox(width: 16),
                  _buildResultCard(context, "Avg Accuracy", "${averageAccuracy.toStringAsFixed(1)}%", Colors.green),
                ],
              ),
              const Spacer(),
              FilledButton(
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                child: const Text("BACK TO HOME"),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultCard(BuildContext context, String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Column(
          children: [
            Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
