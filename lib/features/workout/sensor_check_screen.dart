import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';
import 'camera_guide_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../ble/ble_manager.dart';

class SensorCheckScreen extends ConsumerWidget {
  final String exerciseName;
  const SensorCheckScreen({super.key, required this.exerciseName});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(bleManagerProvider).startScan();
    });
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text("센서 연결 확인"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () async {
            await ref.read(bleManagerProvider).disconnect();

            if (context.mounted) {
              Navigator.pop(context);
            }
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(AppStyles.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              "센서 연결 상태를 확인하고\n운동 분석을 시작합니다.",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 40),
            StreamBuilder<bool>(
              stream: ref.read(bleManagerProvider).connectionStream,
              initialData: ref.read(bleManagerProvider).isConnected,
              builder: (context, snapshot) {
                final bleManager = ref.read(bleManagerProvider);

                final waistConnected = bleManager.isSensorConnected("waist");
                final leftWristConnected = bleManager.isSensorConnected("leftWrist");

                return Column(
                  children: [
                    _buildSensorStatusTile(
                      "허리 센서 (Hanium_Waist)",
                      waistConnected,
                    ),
                    const SizedBox(height: 16),
                    _buildSensorStatusTile(
                      "왼손 센서 (Hanium_Wrist_Left)",
                      leftWristConnected,
                    ),
                    const SizedBox(height: 16),
                    _buildSensorStatusTile(
                      "오른손 센서 (준비 중)",
                      false,
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 8),

            _buildSensorValueText(ref, "waist", "허리"),
            const SizedBox(height: 4),
            _buildSensorValueText(ref, "leftWrist", "왼손"),
            const SizedBox(height: 16),
            _buildSensorStatusTile("AI 카메라", true),
            const Spacer(),

            StreamBuilder<bool>(
              stream: ref.read(bleManagerProvider).connectionStream,
              initialData: ref.read(bleManagerProvider).isConnected,
              builder: (context, snapshot) {
                final bleManager = ref.read(bleManagerProvider);

                final waistConnected = bleManager.isSensorConnected("waist");
                final leftWristConnected = bleManager.isSensorConnected("leftWrist");

                final canProceed = waistConnected || leftWristConnected;

                return FilledButton(
                  onPressed: canProceed
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CameraGuideScreen(
                                exerciseName: exerciseName,
                                sensorBypassMode: false,
                              ),
                            ),
                          );
                        }
                      : null,
                  child: Text(canProceed ? "다음" : "센서 검색 중..."),
                );
              },
            ),
            
            const SizedBox(height: 12),

            Center(
              child: TextButton(
                onPressed: () async {
                  await ref.read(bleManagerProvider).disconnect();

                  if (!context.mounted) return;

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CameraGuideScreen(
                        exerciseName: exerciseName,
                        sensorBypassMode: true,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "센서 없이 시작하기 (테스트 모드)",
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            const Center(
              child: Text(
                "센서가 연결되지 않나요? 도움말 보기",
                style: TextStyle(
                  color: AppColors.textSecondary,
                decoration: TextDecoration.underline,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSensorStatusTile(String name, bool isConnected) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppStyles.borderRadius),
        border: Border.all(
          color: isConnected ? AppColors.primary.withOpacity(0.5) : AppColors.textSecondary.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isConnected ? Icons.bluetooth_connected : Icons.bluetooth_searching,
            color: isConnected ? AppColors.primary : AppColors.textSecondary,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isConnected ? AppColors.textPrimary : AppColors.textSecondary,
              ),
            ),
          ),
          if (isConnected)
            const Icon(Icons.check_circle, color: AppColors.primary)
          else
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.secondary),
            ),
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
            color: AppColors.textSecondary,
            fontSize: 13,
          ),
        );  
      },
    );
  }
}
