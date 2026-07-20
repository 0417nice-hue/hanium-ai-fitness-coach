import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';

class DeviceDashboardScreen extends StatelessWidget {
  const DeviceDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("기기 관리 대시보드")),
      body: ListView(
        padding: const EdgeInsets.all(AppStyles.padding),
        children: [
          _buildDeviceCard("스마트 장갑 (L)", "연결됨", 85, 12),
          const SizedBox(height: 16),
          _buildDeviceCard("스마트 장갑 (R)", "연결됨", 78, 14),
          const SizedBox(height: 16),
          _buildDeviceCard("허리 센서", "연결됨", 92, 8),
          const SizedBox(height: 32),
          const Center(
            child: Text(
              "모든 센서가 정상적으로 작동 중입니다.",
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceCard(String name, String status, int battery, int latency) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(status, style: const TextStyle(color: AppColors.primary)),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildInfoItem(Icons.battery_charging_full, "$battery%", "배터리"),
                _buildInfoItem(Icons.speed, "${latency}ms", "지연 시간"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: AppColors.textSecondary, size: 20),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      ],
    );
  }
}
