import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';

class DebugScreen extends StatefulWidget {
  const DebugScreen({super.key});

  @override
  State<DebugScreen> createState() => _DebugScreenState();
}

class _DebugScreenState extends State<DebugScreen> {
  final List<double> _accelX = [];
  final List<double> _accelY = [];
  final List<double> _accelZ = [];
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startSimulatedData();
  }

  void _startSimulatedData() {
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!mounted) return;
      setState(() {
        _accelX.add(math.Random().nextDouble() * 10 - 5);
        _accelY.add(math.Random().nextDouble() * 10 - 5);
        _accelZ.add(math.Random().nextDouble() * 20);
        if (_accelX.length > 100) {
          _accelX.removeAt(0);
          _accelY.removeAt(0);
          _accelZ.removeAt(0);
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("개발자 디버깅 모드")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text("실시간 센서 Raw Data (가속도)", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Expanded(
              child: CustomPaint(
                painter: RawDataPainter(_accelX, _accelY, _accelZ),
                size: Size.infinite,
              ),
            ),
            const SizedBox(height: 20),
            _buildDataRow("X-Axis", _accelX.isNotEmpty ? _accelX.last : 0),
            _buildDataRow("Y-Axis", _accelY.isNotEmpty ? _accelY.last : 0),
            _buildDataRow("Z-Axis", _accelZ.isNotEmpty ? _accelZ.last : 0),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(String label, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value.toStringAsFixed(3), style: const TextStyle(fontFamily: 'monospace', color: AppColors.primary)),
        ],
      ),
    );
  }
}

class RawDataPainter extends CustomPainter {
  final List<double> x, y, z;
  RawDataPainter(this.x, this.y, this.z);

  @override
  void paint(Canvas canvas, Size size) {
    if (x.length < 2) return;

    final paintX = Paint()..color = Colors.red..strokeWidth = 2..style = PaintingStyle.stroke;
    final paintY = Paint()..color = Colors.green..strokeWidth = 2..style = PaintingStyle.stroke;
    final paintZ = Paint()..color = Colors.blue..strokeWidth = 2..style = PaintingStyle.stroke;

    final double stepX = size.width / 100;
    final double midY = size.height / 2;

    Path createPath(List<double> data) {
      final path = Path();
      path.moveTo(0, midY - (data[0] * 10));
      for (int i = 1; i < data.length; i++) {
        path.lineTo(i * stepX, midY - (data[i] * 10));
      }
      return path;
    }

    canvas.drawPath(createPath(x), paintX);
    canvas.drawPath(createPath(y), paintY);
    canvas.drawPath(createPath(z), paintZ);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
