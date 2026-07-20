import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';
import '../../core/utils/export_helper.dart';

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  String _selectedFilter = "1주일";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("운동 분석"),
        backgroundColor: AppColors.background,
        actions: [
          IconButton(
            icon: const Icon(Icons.ios_share),
            onPressed: () {
              ExportHelper.exportToCsv([
                ['Metric', 'Value'],
                ['자세 안정도', '85%'],
                ['좌우 균형', '92%'],
              ], "workout_analysis");
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppStyles.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFilterRow(),
            const SizedBox(height: 24),
            _buildSectionTitle(context, "성장 그래프 (1RM 변화)"),
            const SizedBox(height: 16),
            _buildLineChart(),
            const SizedBox(height: 32),
            _buildSectionTitle(context, "부위별 밸런스"),
            const SizedBox(height: 16),
            _buildPieChart(),
            const SizedBox(height: 32),
            _buildSectionTitle(context, "바 패스(Bar Path) 분석"),
            const SizedBox(height: 16),
            _buildBarPathCard(),
            const SizedBox(height: 32),
            _buildSectionTitle(context, "센서 기반 정밀 분석"),
            const SizedBox(height: 16),
            _buildSensorAnalysisUI(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: ["1주일", "1개월", "3개월", "전체"].map((filter) {
        bool isSelected = _selectedFilter == filter;
        return ChoiceChip(
          label: Text(filter),
          selected: isSelected,
          onSelected: (val) => setState(() => _selectedFilter = filter),
          selectedColor: AppColors.primary,
          labelStyle: TextStyle(color: isSelected ? Colors.black : Colors.white),
        );
      }).toList(),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18));
  }

  Widget _buildLineChart() {
    return AspectRatio(
      aspectRatio: 1.7,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 24, 16),
          child: LineChart(
            LineChartData(
              lineTouchData: LineTouchData(
                touchTooltipData: LineTouchTooltipData(
                  getTooltipColor: (touchedSpot) => AppColors.surface,
                  getTooltipItems: (spots) => spots.map((s) => LineTooltipItem("${s.y.toInt()}kg", const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold))).toList(),
                ),
              ),
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [const FlSpot(0, 40), const FlSpot(1, 45), const FlSpot(2, 42), const FlSpot(3, 50), const FlSpot(4, 55)],
                  isCurved: true,
                  color: AppColors.primary,
                  barWidth: 4,
                  dotData: const FlDotData(show: true),
                  belowBarData: BarAreaData(show: true, color: AppColors.primary.withValues(alpha: 0.1)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPieChart() {
    return AspectRatio(
      aspectRatio: 1.7,
      child: Card(
        child: PieChart(
          PieChartData(
            pieTouchData: PieTouchData(
              touchCallback: (FlTouchEvent event, pieTouchResponse) {
                // Interaction logic could go here
              },
            ),
            sectionsSpace: 0,
            centerSpaceRadius: 40,
            sections: [
              PieChartSectionData(color: AppColors.primary, value: 40, title: '하체', radius: 50, titleStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
              PieChartSectionData(color: AppColors.secondary, value: 30, title: '상체', radius: 50, titleStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
              PieChartSectionData(color: AppColors.textSecondary, value: 30, title: '코어', radius: 50, titleStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBarPathCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Row(
              children: [
                Icon(Icons.timeline, color: AppColors.primary),
                SizedBox(width: 8),
                Text("데드리프트 수직 궤적", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(10),
              ),
              child: CustomPaint(
                painter: BarPathPainter(),
              ),
            ),
            const SizedBox(height: 12),
            const Text("⚠️ 하단 구간에서 바벨이 몸에서 다소 멀어짐", style: TextStyle(color: AppColors.error, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildSensorAnalysisUI() {
    return Column(
      children: [
        _buildGaugeRow("자세 안정도", 0.85, AppColors.primary),
        const SizedBox(height: 16),
        _buildGaugeRow("좌우 무게중심", 0.92, AppColors.secondary),
      ],
    );
  }

  Widget _buildGaugeRow(String label, double value, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label, style: const TextStyle(color: AppColors.textSecondary)),
                Text("${(value * 100).toInt()}%", style: TextStyle(color: color, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: value,
              backgroundColor: AppColors.background,
              color: color,
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
            ),
          ],
        ),
      ),
    );
  }
}

class BarPathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintNormal = Paint()..color = AppColors.primary..strokeWidth = 3..style = PaintingStyle.stroke;
    final paintWarning = Paint()..color = AppColors.error..strokeWidth = 4..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(size.width / 2, size.height * 0.1);
    path.lineTo(size.width / 2 + 5, size.height * 0.3);
    path.lineTo(size.width / 2 - 2, size.height * 0.6);
    
    // Deviation segment
    final warningPath = Path();
    warningPath.moveTo(size.width / 2 - 2, size.height * 0.6);
    warningPath.quadraticBezierTo(size.width / 2 + 30, size.height * 0.75, size.width / 2 - 5, size.height * 0.9);

    canvas.drawPath(path, paintNormal);
    canvas.drawPath(warningPath, paintWarning);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
