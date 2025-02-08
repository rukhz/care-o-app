import 'package:flutter/material.dart';

enum ShapeType { circle, square, star, triangle }

class Shape {
  final ShapeType type;
  final Offset position;
  final double size;
  final Color color;

  Shape({
    required this.type,
    required this.position,
    required this.size,
    required this.color,
  });

  void draw(Canvas canvas) {}
}
