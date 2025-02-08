import 'package:flutter/material.dart';
import '../models/shape_model.dart';

class ColoringBookPainter extends CustomPainter {
  final List<List<Offset>> drawingPaths;
  final List<Shape> shapes;
  final Color selectedColor;

  ColoringBookPainter({
    required this.drawingPaths,
    required this.shapes,
    required this.selectedColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = selectedColor
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    // Draw pencil paths
    for (var path in drawingPaths) {
      for (int i = 0; i < path.length - 1; i++) {
        canvas.drawLine(path[i], path[i + 1], paint);
      }
    }

    // Draw shapes
    for (var shape in shapes) {
      shape.draw(canvas);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Always repaint when state updates
  }
}
