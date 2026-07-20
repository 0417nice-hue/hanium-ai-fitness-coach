import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';
import '../../core/models/user_profile.dart';
import '../../core/models/workout_record.dart';
import '../workout/exercise_selection_screen.dart';
import '../workout/exercise_guide_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider);
    final records = ref.watch(workoutRecordProvider);
    
    final completedRecords = records.where((r) => !r.isGoal).toList();
    final totalWorkoutCount = completedRecords.length;
    final totalSets = completedRecords.fold(0, (sum, r) => sum + r.sets);
    final totalMinutes = completedRecords.length * 15; 

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppStyles.padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "안녕하세요!",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        "${profile.name} 님",
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined, size: 28),
                    onPressed: () {
                      _showNotificationDrawer(context);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 30),
              _buildStatsCard(context, completedRecords, totalWorkoutCount, totalSets, totalMinutes),
              const SizedBox(height: 30),
              Text(
                "오늘의 운동을 선택하세요",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              _buildSimpleExerciseList(context),
            ],
          ),
        ),
      ),
    );
  }

  void _showNotificationDrawer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("알림", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              _buildNotificationItem("🏅 칭찬 뱃지!", "지난주보다 스쿼트 무게를 10kg 더 들었습니다!"),
              const Divider(),
              _buildNotificationItem("📅 루틴 리마인더", "오늘의 하체 루틴이 기다리고 있어요."),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNotificationItem(String title, String body) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(body),
    );
  }

  Widget _buildStatsCard(BuildContext context, List<WorkoutRecord> records, int count, int sets, int minutes) {
    return InkWell(
      onTap: () => _showDetailedStats(context, records),
      borderRadius: BorderRadius.circular(AppStyles.borderRadius),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("이번 주 운동 현황", style: Theme.of(context).textTheme.bodyLarge),
                  const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem("운동 횟수", "${count}회"),
                  _buildStatItem("총 세트", "${sets}세트"),
                  _buildStatItem("운동 시간", "${minutes}분"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetailedStats(BuildContext context, List<WorkoutRecord> records) {
    // Group records by exercise
    final Map<String, List<WorkoutRecord>> grouped = {};
    for (var r in records) {
      grouped.putIfAbsent(r.exerciseName, () => []).add(r);
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          maxChildSize: 0.9,
          expand: false,
          builder: (_, scrollController) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2)))),
                  const SizedBox(height: 24),
                  const Text("이번 주 종목별 현황", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  const SizedBox(height: 20),
                  Expanded(
                    child: grouped.isEmpty 
                    ? const Center(child: Text("운동 기록이 없습니다.", style: TextStyle(color: AppColors.textSecondary)))
                    : ListView(
                        controller: scrollController,
                        children: grouped.entries.map((entry) {
                          final exercise = entry.key;
                          final list = entry.value;
                          final reps = list.length; // Count of occurrences
                          final totalSets = list.fold(0, (sum, r) => sum + r.sets);
                          final totalWeight = list.fold(0.0, (sum, r) => sum + r.weight);
                          final avgWeight = totalWeight / list.length;

                          return Card(
                            margin: const EdgeInsets.only(bottom: 16),
                            color: AppColors.background,
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(16),
                              title: Text(exercise, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text("총 $totalSets세트 | 평균 ${avgWeight.toStringAsFixed(1)}kg", style: const TextStyle(color: AppColors.textSecondary)),
                              ),
                              trailing: Text("${reps}회", style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 20)),
                            ),
                          );
                        }).toList(),
                      ),
                  ),
                ],
              ),
            );
          }
        );
      },
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildSimpleExerciseList(BuildContext context) {
    return Column(
      children: [
        _buildExerciseTile(context, "데드리프트", "컨디션 후면 강화", Icons.fitness_center),
        const SizedBox(height: 12),
        _buildExerciseTile(context, "바벨 로우", "등 근육 강화", Icons.accessibility_new),
        const SizedBox(height: 12),
        _buildExerciseTile(context, "스쿼트", "하체 근육 강화", Icons.directions_run),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ExerciseSelectionScreen()),
            );
          },
          child: const Text("전체 운동 보기"),
        ),
      ],
    );
  }

  Widget _buildExerciseTile(BuildContext context, String title, String subtitle, IconData icon) {
    return Card(
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ExerciseGuideScreen(exerciseName: title)),
            );
        },
      ),
    );
  }
}
