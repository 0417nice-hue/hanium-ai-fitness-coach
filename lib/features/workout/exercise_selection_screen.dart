import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';
import 'exercise_guide_screen.dart';

class ExerciseSelectionScreen extends StatefulWidget {
  const ExerciseSelectionScreen({super.key});

  @override
  State<ExerciseSelectionScreen> createState() => _ExerciseSelectionScreenState();
}

class _ExerciseSelectionScreenState extends State<ExerciseSelectionScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("운동 선택"),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          tabs: const [
            Tab(text: "전체"),
            Tab(text: "하체"),
            Tab(text: "가슴/어깨"),
            Tab(text: "등"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildExerciseList(context, "전체"),
          _buildExerciseList(context, "하체"),
          _buildExerciseList(context, "가슴/어깨"),
          _buildExerciseList(context, "등"),
        ],
      ),
    );
  }

  Widget _buildExerciseList(BuildContext context, String category) {
    List<Widget> exercises = [];
    
    if (category == "전체" || category == "하체") {
      exercises.add(_buildExerciseSection(context, "스쿼트", "하체 근육 및 코어 강화", Icons.directions_run));
      exercises.add(const SizedBox(height: 16));
    }
    
    if (category == "전체" || category == "가슴/어깨") {
      exercises.add(_buildExerciseSection(context, "숄더프레스", "어깨 근육 및 상체 강화", Icons.fitness_center));
      exercises.add(const SizedBox(height: 16));
    }

    if (category == "전체" || category == "등") {
      exercises.add(_buildExerciseSection(context, "바벨 로우", "등 근육 강화", Icons.accessibility_new));
      exercises.add(const SizedBox(height: 16));
      exercises.add(_buildExerciseSection(context, "데드리프트", "컨디션 후면 강화", Icons.fitness_center));
      exercises.add(const SizedBox(height: 16));
    }

    exercises.add(_buildExerciseSection(context, "준비 중", "더 많은 운동이 추가될 예정입니다.", Icons.add));

    return ListView(
      padding: const EdgeInsets.all(AppStyles.padding),
      children: exercises,
    );
  }

  Widget _buildExerciseSection(BuildContext context, String title, String subtitle, IconData icon) {
    return Card(
      child: InkWell(
        onTap: title == "준비 중" ? null : () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ExerciseGuideScreen(exerciseName: title),
            ),
          );
        },
        borderRadius: BorderRadius.circular(AppStyles.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: AppColors.primary, size: 40),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(color: AppColors.textSecondary)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}
