import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';
import '../../core/models/workout_record.dart';
import '../../core/utils/export_helper.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  final bool isGoalSettingMode;
  const HistoryScreen({super.key, this.isGoalSettingMode = false});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  String _formatDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

  @override
  Widget build(BuildContext context) {
    final records = ref.watch(workoutRecordProvider);
    final selectedDateStr = _formatDate(_selectedDay!);
    final dailyRecords = records.where((r) => r.date == selectedDateStr && !r.isGoal).toList();
    final dailyGoals = records.where((r) => r.date == selectedDateStr && r.isGoal).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isGoalSettingMode ? "운동 목표 설정" : "운동 기록"),
        backgroundColor: AppColors.background,
        actions: [
          IconButton(
            icon: const Icon(Icons.ios_share),
            onPressed: () {
              final exportData = [
                ['Date', 'Exercise', 'Weight', 'Sets', 'Reps', 'Type'],
                ...records.map((r) => [r.date, r.exerciseName, "${r.weight}kg", r.sets, r.reps, r.isGoal ? "Goal" : "Record"]),
              ];
              ExportHelper.exportToCsv(exportData, "workout_data_export");
            },
          ),
        ],
      ),
      body: Column(
        children: [
          if (widget.isGoalSettingMode)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: AppColors.primary.withValues(alpha: 0.1),
              child: const Text(
                "💡 목표를 설정할 날짜를 선택해 주세요.",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
            ),
          TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            eventLoader: (day) {
              final dateStr = _formatDate(day);
              return records.where((r) => r.date == dateStr).toList();
            },
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
              if (widget.isGoalSettingMode) {
                _showGoalSettingDialog(context, selectedDay);
              }
            },
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            calendarStyle: const CalendarStyle(
              todayDecoration: BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
              selectedDecoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              markerDecoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            ),
            headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true),
          ),
          const Divider(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppStyles.padding),
              children: [
                if (widget.isGoalSettingMode) ...[
                  const Text("설정된 목표 (길게 눌러 삭제)", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                  const SizedBox(height: 10),
                  ...dailyGoals.map((g) => InkWell(
                    onLongPress: () => _showDeleteConfirmDialog(context, g),
                    child: _buildRecordTile(g.exerciseName, "${g.weight}kg", "${g.sets}세트 / ${g.reps}회", isGoal: true),
                  )),
                  if (dailyGoals.isEmpty) const Center(child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Text("목표가 없습니다. 날짜를 눌러 추가하세요.", style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  )),
                ] else ...[
                  const Text("오늘의 기록", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.secondary)),
                  const SizedBox(height: 10),
                  ...dailyRecords.map((r) => _buildRecordTile(r.exerciseName, "${r.weight}kg", "${r.sets}세트 / ${r.reps}회")),
                  if (dailyRecords.isEmpty) const Center(child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Text("기록이 없습니다.", style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  )),
                  const SizedBox(height: 24),
                  _buildAiFeedbackCard(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmDialog(BuildContext context, WorkoutRecord record) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("목표 삭제"),
        content: Text("${record.exerciseName} 목표를 삭제하시겠습니까?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("취소")),
          TextButton(
            onPressed: () {
              ref.read(workoutRecordProvider.notifier).deleteRecord(record);
              Navigator.pop(context);
            },
            child: const Text("삭제", style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  void _showGoalSettingDialog(BuildContext context, DateTime date) {
    String selectedExercise = "데드리프트";
    final weightController = TextEditingController();
    final setsController = TextEditingController();
    final repsController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text("${date.month}월 ${date.day}일 목표 설정"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: selectedExercise,
                  decoration: const InputDecoration(labelText: "운동 종목"),
                  items: ["데드리프트", "바벨 로우", "스쿼트"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (val) => setDialogState(() => selectedExercise = val!),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: weightController,
                  decoration: const InputDecoration(labelText: "목표 중량 (kg)"),
                  keyboardType: TextInputType.number,
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: setsController,
                        decoration: const InputDecoration(labelText: "목표 세트"),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: repsController,
                        decoration: const InputDecoration(labelText: "목표 회수"),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("취소")),
            FilledButton(
              onPressed: () {
                final record = WorkoutRecord(
                  date: _formatDate(date),
                  exerciseName: selectedExercise,
                  weight: double.tryParse(weightController.text) ?? 0,
                  sets: int.tryParse(setsController.text) ?? 0,
                  reps: int.tryParse(repsController.text) ?? 0,
                  isGoal: true,
                );
                ref.read(workoutRecordProvider.notifier).addRecord(record);
                Navigator.pop(context);
              },
              child: const Text("저장"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecordTile(String title, String weight, String reps, {bool isGoal = false}) {
    return Card(
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(reps),
        trailing: Text(weight, style: TextStyle(color: isGoal ? AppColors.primary : AppColors.secondary, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }

  Widget _buildAiFeedbackCard() {
    return Card(
      color: AppColors.secondary.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: AppColors.secondary.withValues(alpha: 0.3)),
      ),
      child: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome, color: AppColors.secondary, size: 20),
                SizedBox(width: 8),
                Text("AI 자세 분석 피드백", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.secondary)),
              ],
            ),
            SizedBox(height: 12),
            Text(
              "• 데드리프트 시 하중이 발 앞꿈치로 쏠리는 경향이 있습니다. 엉덩이를 조금 더 뒤로 빼주세요.\n• 스쿼트의 깊이가 매우 일정합니다. 훌륭해요! 👏",
              style: TextStyle(fontSize: 13, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
