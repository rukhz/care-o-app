import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class ColoringToolbar extends StatelessWidget {
  final Color selectedColor;
  final bool isPencilMode;
  final Function(Color) onColorSelected;
  final Function() onToggleMode;
  final Function() onUndo;
  final Function() onDelete;

  ColoringToolbar({
    required this.selectedColor,
    required this.isPencilMode,
    required this.onColorSelected,
    required this.onToggleMode,
    required this.onUndo,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: Icon(Icons.color_lens, color: selectedColor),
            onPressed: () {
              _showColorPicker(context);
            },
          ),
          IconButton(
            icon: Icon(isPencilMode ? Icons.create : Icons.shape_line),
            onPressed: onToggleMode,
          ),
          IconButton(
            icon: Icon(Icons.undo),
            onPressed: onUndo,
          ),
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }

  void _showColorPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Select Color'),
          content: SingleChildScrollView(
            child: BlockPicker(
              pickerColor: selectedColor,
              onColorChanged: onColorSelected,
            ),
          ),
        );
      },
    );
  }
}
