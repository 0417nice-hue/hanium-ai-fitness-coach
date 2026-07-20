import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';
import '../../core/models/workout_record.dart';

class WorkoutResultScreen extends ConsumerWidget {
  final String exerciseName;
  final int reps;
  final int sets;
  final double weight;
  final double accuracy;

  const WorkoutResultScreen({
    super.key,
    this.exerciseName = "데드리프트",
    this.reps = 10,
    this.sets = 3,
    this.weight = 80.0,
    this.accuracy = 85.0,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text("운동 분석 결과"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppStyles.padding),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildScoreCircle(accuracy),
            const SizedBox(height: 40),
            _buildDetailedAnalysis(context),
            const SizedBox(height: 24),
            _buildAiCoachingCard(context),
            const SizedBox(height: 40),
            FilledButton(
              onPressed: () {
                final record = WorkoutRecord(
                  date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
                  exerciseName: exerciseName,
                  weight: weight,
                  sets: sets,
                  reps: reps,
                  isGoal: false,
                );
                ref.read(workoutRecordProvider.notifier).addRecord(record);
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text("기록 저장 및 홈으로"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreCircle(double score) {
    return Center(
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.primary, width: 8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("종합 점수", style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            Text("${score.toInt()}", style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.primary)),
            Text(score >= 80 ? "좋아요! 👍" : "조금 더 힘내요! 💪", style: TextStyle(color: AppColors.primary.withValues(alpha: 0.8), fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailedAnalysis(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("세부 분석", style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18)),
            const SizedBox(height: 20),
            _buildAnalysisRow("자세 안정성", 4),
            _buildAnalysisRow("허리 유연성", 5),
            _buildAnalysisRow("속도 일관성", 3),
            _buildAnalysisRow("좌우 균형", 4),
            _buildAnalysisRow("반동 사용", 2),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalysisRow(String label, int stars) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < stars ? Icons.star_rounded : Icons.star_outline_rounded,
                color: index < stars ? AppColors.warning : AppColors.textSecondary.withValues(alpha: 0.3),
                size: 20,
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildAiCoachingCard(BuildContext context) {
    return Card(
      color: AppColors.secondary.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppStyles.borderRadius),
        side: BorderSide(color: AppColors.secondary.withValues(alpha: 0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.auto_awesome, color: AppColors.secondary),
                SizedBox(width: 8),
                Text("AI 코칭 요약", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.secondary)),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              "전반적으로 좋은 자세를 유지했습니다. 다만 허리 각도가 2~3회 과도하게 굽혀졌어요. 다음 세트에서는 엉덩이를 조금 더 뒤로 빼고 시작해보세요!",
              style: TextStyle(height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
