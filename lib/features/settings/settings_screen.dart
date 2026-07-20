import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';
import '../../core/models/user_profile.dart';
import '../../core/models/badge_model.dart';
import '../history/history_screen.dart';
import 'device_dashboard_screen.dart';
import 'debug_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  int _debugTapCount = 0;

  final List<BadgeModel> _badges = [
    BadgeModel(id: '1', title: '쌍망치', description: '데드리프트 100kg 달성!', emoji: '🔨', isUnlocked: true, condition: '데드리프트 100kg'),
    BadgeModel(id: '2', title: '한달개근', description: '한 달 동안 매일 운동 완료', emoji: '🔥', isUnlocked: true, condition: '30일 연속 운동'),
    BadgeModel(id: '3', title: '밸런스킹', description: '좌우 균형 95% 이상 달성', emoji: '⚖️', isUnlocked: false, condition: '평균 밸런스 95%'),
    BadgeModel(id: '4', title: '에너자이저', description: '총 운동 시간 1000분 돌파', emoji: '🔋', isUnlocked: false, condition: '1000분 운동'),
  ];

  void _onEmptySpaceTap() {
    _debugTapCount++;
    if (_debugTapCount >= 5) {
      _debugTapCount = 0;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const DebugScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(userProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("설정"),
        backgroundColor: AppColors.background,
      ),
      body: GestureDetector(
        onTap: _onEmptySpaceTap,
        behavior: HitTestBehavior.translucent,
        child: ListView(
          padding: const EdgeInsets.all(AppStyles.padding),
          children: [
            _buildPlayerCard(context, profile),
            const SizedBox(height: 24),
            _buildSectionTitle("기기 관리"),
            _buildSettingTile(
              context,
              "기기 연동 (AI 피트니스 코치)",
              Icons.bluetooth,
              trailing: const Text("연결됨", style: TextStyle(color: AppColors.primary)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DeviceDashboardScreen()),
                );
              },
            ),
            const SizedBox(height: 24),
            _buildSectionTitle("일반"),
            _buildSettingTile(
              context,
              "운동 목표 설정",
              Icons.flag_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HistoryScreen(isGoalSettingMode: true)),
                );
              },
            ),
            _buildSettingTile(context, "알림 설정", Icons.notifications_outlined),
            _buildSettingTile(context, "앱 정보", Icons.info_outline),
            const SizedBox(height: 40),
            TextButton(
              onPressed: () {},
              child: const Text("로그아웃", style: TextStyle(color: AppColors.error)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerCard(BuildContext context, UserProfile profile) {
    return Card(
      elevation: 8,
      shadowColor: AppColors.primary.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.primary, width: 1),
      ),
      child: InkWell(
        onTap: () => _showEditProfileDialog(context, profile),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [AppColors.surface, AppColors.surface.withValues(alpha: 0.8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.person, size: 45, color: Colors.black),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(profile.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        Text("Lv.12 파워 리프터", style: TextStyle(color: AppColors.primary.withValues(alpha: 0.8), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildCardStat("체중", "${profile.weight}kg"),
                  _buildCardStat("근육량", "${profile.skeletalMuscleMass}kg"),
                  _buildCardStat("최고 1RM", "140kg"),
                ],
              ),
              const Divider(height: 32, color: AppColors.textSecondary),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text("최근 획득 뱃지", style: TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 12),
              // REMOVED THE GREY CONTAINER AND ENSURED DYNAMIC LIST
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _badges.length,
                  itemBuilder: (context, index) {
                    final badge = _badges[index];
                    return _buildBadge(context, badge);
                  },
                ),
              ),
              const SizedBox(height: 10),
              const Align(
                alignment: Alignment.centerRight,
                child: Text("뱃지를 눌러 조건을 확인하세요 ℹ️", style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBadge(BuildContext context, BadgeModel badge) {
    return Tooltip(
      message: "${badge.description}\n(달성 조건: ${badge.condition})",
      triggerMode: TooltipTriggerMode.tap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: badge.isUnlocked ? AppColors.background : AppColors.background.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: badge.isUnlocked ? AppColors.primary.withValues(alpha: 0.5) : AppColors.textSecondary.withValues(alpha: 0.1),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!badge.isUnlocked) ...[
              const Icon(Icons.lock, size: 14, color: Colors.grey),
              const SizedBox(width: 6),
            ],
            ColorFiltered(
              colorFilter: badge.isUnlocked 
                ? const ColorFilter.mode(Colors.transparent, BlendMode.multiply) 
                : const ColorFilter.mode(Colors.grey, BlendMode.saturation),
              child: Text(badge.emoji, style: const TextStyle(fontSize: 18)),
            ),
            const SizedBox(width: 6),
            Text(
              badge.title, 
              style: TextStyle(
                fontSize: 12, 
                fontWeight: FontWeight.bold,
                color: badge.isUnlocked ? Colors.white : Colors.grey,
              )
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }

  void _showEditProfileDialog(BuildContext context, UserProfile profile) {
    final nameController = TextEditingController(text: profile.name);
    final weightController = TextEditingController(text: profile.weight.toString());
    final muscleController = TextEditingController(text: profile.skeletalMuscleMass.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("프로필 수정"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "이름")),
            TextField(controller: weightController, decoration: const InputDecoration(labelText: "체중 (kg)"), keyboardType: TextInputType.number),
            TextField(controller: muscleController, decoration: const InputDecoration(labelText: "골격근량 (kg)"), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("취소")),
          FilledButton(
            onPressed: () {
              ref.read(userProfileProvider.notifier).updateProfile(
                name: nameController.text,
                weight: double.tryParse(weightController.text) ?? profile.weight,
                muscle: double.tryParse(muscleController.text) ?? profile.skeletalMuscleMass,
              );
              Navigator.pop(context);
            },
            child: const Text("저장"),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textSecondary),
      ),
    );
  }

  Widget _buildSettingTile(BuildContext context, String title, IconData icon, {Widget? trailing, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textPrimary),
      title: Text(title),
      trailing: trailing ?? const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
    );
  }
}
