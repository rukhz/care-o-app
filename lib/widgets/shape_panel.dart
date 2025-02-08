import 'package:flutter/material.dart';
import '../models/shape_model.dart';

class ShapePanel extends StatelessWidget {
  final ShapeType? selectedShapeType;
  final Function(ShapeType) onShapeSelected;

  ShapePanel({
    required this.selectedShapeType,
    required this.onShapeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: ShapeType.values.map((type) {
          return GestureDetector(
            onTap: () => onShapeSelected(type),
            child: Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selectedShapeType == type ? Colors.amber : Colors.grey,
              ),
              child: Icon(
                _getShapeIcon(type),
                color: selectedShapeType == type ? Colors.white : Colors.black,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  IconData _getShapeIcon(ShapeType type) {
    switch (type) {
      case ShapeType.circle:
        return Icons.circle;
      case ShapeType.square:
        return Icons.crop_square;
      case ShapeType.star:
        return Icons.star;
      case ShapeType.triangle:
        return Icons.change_history; // Triangle icon
    }
  }
}
