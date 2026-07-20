import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';
import 'goal_setting_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../ble/ble_manager.dart';

class CameraGuideScreen extends ConsumerWidget {
  final String exerciseName;
  final bool sensorBypassMode;

  const CameraGuideScreen({
    super.key,
    required this.exerciseName,
    this.sensorBypassMode = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("카메라 위치 가이드"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppStyles.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text(
              "아래 그림과 같이 카메라를\n설치해 주세요.",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            // Real Illustration Background
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppStyles.borderRadius),
                  image: const DecorationImage(
                    image: NetworkImage('https://images.unsplash.com/photo-1574680096145-d05b474e2155?q=80&w=1000&auto=format&fit=crop'),
                    fit: BoxFit.cover,
                    opacity: 0.4,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primary, width: 2),
                      ),
                      child: const Icon(Icons.camera_front_rounded, size: 80, color: AppColors.primary),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "전신이 화면에 나오도록\n3m 정도 거리를 두세요.", 
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white, shadows: [Shadow(blurRadius: 10, color: Colors.black)]),
                    ),
                    const SizedBox(height: 20),
                    // Distance Guide Line
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.person, color: AppColors.secondary),
                        Container(width: 100, height: 2, color: AppColors.secondary.withValues(alpha: 0.5)),
                        const Text(" 3m ", style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold)),
                        Container(width: 20, height: 2, color: AppColors.secondary.withValues(alpha: 0.5)),
                        const Icon(Icons.smartphone, color: AppColors.secondary),
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            _buildCheckPoint("사람 전체가 화면에 들어오도록"),
            _buildCheckPoint("측면에서 촬영"),
            _buildCheckPoint("밝은 곳에서 촬영"),
            const SizedBox(height: 16),
            _buildSensorValueText(ref, "waist", "허리"),
            const SizedBox(height: 4),
            _buildSensorValueText(ref, "leftWrist", "왼손"),
            const SizedBox(height: 40),
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GoalSettingScreen(
                      exerciseName: exerciseName,
                      sensorBypassMode: sensorBypassMode,
                    ),
                  ),
                );
              },
              child: const Text("준비 완료"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: AppColors.primary),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 16, color: AppColors.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildSensorValueText(
    WidgetRef ref,
    String sensorId,
    String sensorName,
  ) {
    return StreamBuilder<Map<String, dynamic>>(
      stream: ref
          .read(bleManagerProvider)
          .sensorDataStream
          .where((data) => data["device"] == sensorId),
      builder: (context, snapshot) {
        final data = snapshot.data;

        if (data == null || data.isEmpty) {
          return Text(
            "$sensorName 센서값 수신 대기 중",
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          );
        }

        final ax = (data["ax"] as num?)?.toDouble() ?? 0;
        final ay = (data["ay"] as num?)?.toDouble() ?? 0;
        final az = (data["az"] as num?)?.toDouble() ?? 0;

        return Text(
          "$sensorName 센서값  X: ${ax.toStringAsFixed(2)}  Y: ${ay.toStringAsFixed(2)}  Z: ${az.toStringAsFixed(2)}",
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 13,
          ),
        );
      },
    );
  }
}
