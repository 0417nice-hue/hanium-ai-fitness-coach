import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';
import 'workout_result_screen.dart';

class SetSummaryScreen extends StatelessWidget {
  final String exerciseName;
  final int reps;
  final double accuracy;
  final int currentSet;
  final int totalSets;
  final String feedback;

  const SetSummaryScreen({
    super.key,
    required this.exerciseName,
    required this.reps,
    required this.accuracy,
    required this.currentSet,
    required this.totalSets,
    required this.feedback,
  });

  @override
  Widget build(BuildContext context) {
    final bool isLastSet = currentSet >= totalSets;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppStyles.padding),
          child: Column(
            children: [
              const SizedBox(height: 24),
              const Center(
                child: Text("🎊", style: TextStyle(fontSize: 44)),
              ),
              const SizedBox(height: 8),
              Text("$currentSet세트 완료!", style: Theme.of(context).textTheme.headlineLarge),
              const Text("수고하셨습니다.", style: TextStyle(color: AppColors.textSecondary)),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(
                    children: [
                      _buildSummaryRow("반복 횟수", "$reps회"),
                      const Divider(height: 20),
                      _buildSummaryRow("평균 정확도", "${accuracy.toInt()}%"),
                      const Divider(height: 20),
                      _buildSummaryRow("남은 세트", "${totalSets - currentSet}세트"),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(AppStyles.borderRadius),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "이번 세트 피드백",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      feedback,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),
              if (!isLastSet)
                FilledButton(
                  onPressed: () {
                    Navigator.pop(context); // 다시 운동 화면으로 (다음 세트)
                  },
                  child: const Text("다음 세트 시작"),
                ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WorkoutResultScreen(
                        exerciseName: exerciseName,
                        reps: reps,
                        sets: currentSet,
                        accuracy: accuracy,
                        weight: exerciseName == "데드리프트" ? 80.0 : (exerciseName == "바벨 로우" ? 60.0 : 0.0),
                      ),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  side: const BorderSide(color: AppColors.textSecondary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppStyles.borderRadius)),
                ),
                child: Text(isLastSet ? "결과 보기" : "운동 종료", style: const TextStyle(color: Colors.white)),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isWarning = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 16)),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isWarning ? AppColors.error : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
