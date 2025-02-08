import 'package:flutter/material.dart';
import '../shared/coloring_painter.dart';
import '../widgets/coloring_toolbar.dart';
import '../widgets/shape_panel.dart';
import '../models/shape_model.dart';

class ColoringBookScreen extends StatefulWidget {
  @override
  _ColoringBookScreenState createState() => _ColoringBookScreenState();
}

class _ColoringBookScreenState extends State<ColoringBookScreen> {
  List<List<Offset>> drawingPaths = [];
  List<Shape> shapes = [];
  Color selectedColor = Colors.black;
  bool isPencilMode = true;
  ShapeType? selectedShapeType;

  void _onColorSelected(Color color) {
    setState(() {
      selectedColor = color;
    });
  }

  void _onToggleMode() {
    setState(() {
      isPencilMode = !isPencilMode;
      selectedShapeType = null; // Reset shape selection
    });
  }

  void _onUndo() {
    setState(() {
      if (isPencilMode && drawingPaths.isNotEmpty) {
        drawingPaths.removeLast();
      } else if (!isPencilMode && shapes.isNotEmpty) {
        shapes.removeLast();
      }
    });
  }

  void _onDelete() {
    setState(() {
      drawingPaths.clear();
      shapes.clear();
    });
  }

  void _onShapeSelected(ShapeType type) {
    setState(() {
      selectedShapeType = type;
      isPencilMode = false; // Automatically switch to shape mode
    });
  }

  void _onPanStart(DragStartDetails details) {
    if (isPencilMode) {
      setState(() {
        drawingPaths.add([details.localPosition]);
      });
    } else if (selectedShapeType != null) {
      setState(() {
        shapes.add(Shape(
          type: selectedShapeType!,
          position: details.localPosition,
          size: 50.0,
          color: selectedColor,
        ));
      });
    }
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (isPencilMode) {
      setState(() {
        drawingPaths.last.add(details.localPosition);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coloring Book'),
        backgroundColor: Colors.amber,
      ),
      body: Column(
        children: [
          ColoringToolbar(
            selectedColor: selectedColor,
            isPencilMode: isPencilMode,
            onColorSelected: _onColorSelected,
            onToggleMode: _onToggleMode,
            onUndo: _onUndo,
            onDelete: _onDelete,
          ),
          Expanded(
            child: GestureDetector(
              onPanStart: _onPanStart,
              onPanUpdate: _onPanUpdate,
              child: CustomPaint(
                painter: ColoringBookPainter(
                  drawingPaths: drawingPaths,
                  shapes: shapes,
                  selectedColor: selectedColor,
                ),
                child: Container(color: Colors.white),
              ),
            ),
          ),
          ShapePanel(
            selectedShapeType: selectedShapeType,
            onShapeSelected: _onShapeSelected,
          ),
        ],
      ),
    );
  }
}
