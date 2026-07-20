import 'package:flutter/material.dart';
import 'pose_analyzer.dart';

class PosePainter extends CustomPainter {
  final Map<int, PoseLandmark> landmarks;
  final Size imageSize;

  PosePainter(this.landmarks, this.imageSize);

  @override
  void paint(Canvas canvas, Size size) {
    if (landmarks.isEmpty) return;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..color = Colors.greenAccent;

    final dotPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.redAccent;

    double scaleX = size.width / imageSize.width;
    double scaleY = size.height / imageSize.height;

    // Helper to get scaled offset with horizontal flip for front camera mirroring
    Offset getOffset(int index) {
      final lm = landmarks[index];
      if (lm == null || lm.visibility < 0.5) return Offset.zero;

      // ML Kit coordinates are in the image space.
      // Since it's the front camera, we flip X to match the mirrored preview.
      double x = (imageSize.width - lm.x) * scaleX;
      double y = lm.y * scaleY;

      return Offset(x, y);
    }

    // Draw skeleton connections for upper body
    void drawLine(int start, int end) {
      final p1 = getOffset(start);
      final p2 = getOffset(end);
      if (p1 != Offset.zero && p2 != Offset.zero) {
        canvas.drawLine(p1, p2, paint);
      }
    }

    // Upper body connections
    drawLine(11, 12); // Shoulders
    drawLine(11, 13); // Left arm
    drawLine(13, 15);
    drawLine(12, 14); // Right arm
    drawLine(14, 16);
    drawLine(11, 23); // Torso
    drawLine(12, 24);
    drawLine(23, 24);

    // Draw joint dots
    for (final index in [11, 12, 13, 14, 15, 16]) {
      final offset = getOffset(index);
      if (offset != Offset.zero) {
        canvas.drawCircle(offset, 6.0, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(PosePainter oldDelegate) => true;
}
