import 'package:flutter/material.dart';

import 'dart:math' as math;

import '../../../../core/theme/app_text_styles.dart';
import '../../data/models/spin_theme_model.dart';

class WheelPainter extends CustomPainter {
  final List<SliceData> slices;
  final double textSize;
  final int sliceRepeat;
  final String textField;
  final VoidCallback removeItem;

  WheelPainter({
    required this.slices,
    required this.textSize,
    required this.sliceRepeat,
    required this.textField,
    required this.removeItem,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final paint = Paint()..style = PaintingStyle.fill;

    for (var i = 0; i < slices.length; i++) {
      final startAngle = i * 2 * math.pi / slices.length;
      final sweepAngle = 2 * math.pi / slices.length;
      paint.color = slices[i].color;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle - math.pi / 2,
        sweepAngle,
        true,
        paint,
      );
      final textPainter = TextPainter(
        text: TextSpan(
          text: slices[i].text.isEmpty ? slices[i].label : slices[i].text,
          style: CustomTextStyles.textWhite16.copyWith(fontSize: textSize),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();

      final textAngle = startAngle + sweepAngle / 2 - math.pi / 2; // Adjust for top start
      final textRadius = radius * 0.6;
      final textX = center.dx + textRadius * math.cos(textAngle) - textPainter.width / 2;
      final textY = center.dy + textRadius * math.sin(textAngle) - textPainter.height / 2;

      canvas.save();
      canvas.translate(textX, textY);
      textPainter.paint(canvas, Offset.zero);
      canvas.restore();
    }

    paint.color = Colors.white;
    canvas.drawCircle(center, radius * 0.15, paint);
  }

  @override
  bool shouldRepaint(covariant WheelPainter oldDelegate) {
    return oldDelegate.slices != slices || oldDelegate.textSize != textSize || oldDelegate.sliceRepeat != sliceRepeat || oldDelegate.textField != textField || oldDelegate.removeItem != removeItem;
  }
}