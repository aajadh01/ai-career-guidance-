import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class RadarChartView extends StatelessWidget {
  final Map<String, double> data; // e.g. {'Analytical': 85, 'Technical': 78, ...}
  final Map<String, double>? comparisonData; // Previous version for reassessment
  final double size;

  const RadarChartView({
    super.key,
    required this.data,
    this.comparisonData,
    this.size = 280,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _RadarChartPainter(
            data: data,
            comparisonData: comparisonData,
          ),
        ),
      ),
    );
  }
}

class _RadarChartPainter extends CustomPainter {
  final Map<String, double> data;
  final Map<String, double>? comparisonData;

  _RadarChartPainter({
    required this.data,
    this.comparisonData,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) * 0.72;
    final keys = data.keys.toList();
    final count = keys.length;

    if (count < 3) return;

    final angleStep = (math.pi * 2) / count;

    // 1. Draw Concentric Web Polygons (20%, 40%, 60%, 80%, 100%)
    final webPaint = Paint()
      ..color = AppColors.cardBorder
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (int step = 1; step <= 5; step++) {
      final stepRadius = radius * (step / 5);
      final path = Path();

      for (int i = 0; i < count; i++) {
        final angle = -math.pi / 2 + (i * angleStep);
        final x = center.dx + stepRadius * math.cos(angle);
        final y = center.dy + stepRadius * math.sin(angle);

        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();
      canvas.drawPath(path, webPaint);
    }

    // 2. Draw Radial Axis Lines and Labels
    final axisPaint = Paint()
      ..color = AppColors.accent.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );

    for (int i = 0; i < count; i++) {
      final angle = -math.pi / 2 + (i * angleStep);
      final axisEnd = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      canvas.drawLine(center, axisEnd, axisPaint);

      // Draw Label
      final labelRadius = radius + 22;
      final labelPos = Offset(
        center.dx + labelRadius * math.cos(angle),
        center.dy + labelRadius * math.sin(angle),
      );

      final label = keys[i];
      final val = data[label]?.round() ?? 0;
      textPainter.text = TextSpan(
        children: [
          TextSpan(
            text: '$label\n',
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          TextSpan(
            text: '$val',
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(labelPos.dx - (textPainter.width / 2), labelPos.dy - (textPainter.height / 2)),
      );
    }

    // 3. Draw Comparison Polygon (if reassessment)
    if (comparisonData != null && comparisonData!.isNotEmpty) {
      final prevPath = Path();
      for (int i = 0; i < count; i++) {
        final angle = -math.pi / 2 + (i * angleStep);
        final score = (comparisonData![keys[i]] ?? 50.0).clamp(0, 100);
        final r = radius * (score / 100.0);
        final pt = Offset(center.dx + r * math.cos(angle), center.dy + r * math.sin(angle));

        if (i == 0) {
          prevPath.moveTo(pt.dx, pt.dy);
        } else {
          prevPath.lineTo(pt.dx, pt.dy);
        }
      }
      prevPath.close();

      final prevFill = Paint()
        ..color = AppColors.warning.withValues(alpha: 0.2)
        ..style = PaintingStyle.fill;
      final prevStroke = Paint()
        ..color = AppColors.warning
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;

      canvas.drawPath(prevPath, prevFill);
      canvas.drawPath(prevPath, prevStroke);
    }

    // 4. Draw Current Data Polygon
    final dataPath = Path();
    final points = <Offset>[];

    for (int i = 0; i < count; i++) {
      final angle = -math.pi / 2 + (i * angleStep);
      final score = (data[keys[i]] ?? 50.0).clamp(0, 100);
      final r = radius * (score / 100.0);
      final pt = Offset(center.dx + r * math.cos(angle), center.dy + r * math.sin(angle));
      points.add(pt);

      if (i == 0) {
        dataPath.moveTo(pt.dx, pt.dy);
      } else {
        dataPath.lineTo(pt.dx, pt.dy);
      }
    }
    dataPath.close();

    final fillPaint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.28)
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    canvas.drawPath(dataPath, fillPaint);
    canvas.drawPath(dataPath, strokePaint);

    // Draw vertex dots
    final dotPaint = Paint()..color = AppColors.primary;
    final dotInnerPaint = Paint()..color = Colors.white;

    for (final pt in points) {
      canvas.drawCircle(pt, 5, dotPaint);
      canvas.drawCircle(pt, 2.5, dotInnerPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _RadarChartPainter oldDelegate) => true;
}
