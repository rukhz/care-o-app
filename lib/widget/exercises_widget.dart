import 'package:flutter/material.dart';
import 'package:careo_new/data/exercises_sets.dart';
import 'package:careo_new/model/exercise_set.dart';
import 'package:careo_new/widget/exercise_set.dart';

class ExercisesWidget extends StatefulWidget {
  const ExercisesWidget({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _ExercisesWidgetState createState() => _ExercisesWidgetState();
}

class _ExercisesWidgetState extends State<ExercisesWidget> {
  ExerciseType selectedType = ExerciseType.low;

  @override
  Widget build(BuildContext context) => SliverPadding(
        padding: const EdgeInsets.all(16),
        sliver: SliverList(
          delegate: SliverChildListDelegate(
            [
              SizedBox(height: 8),
              Text(
                'Exercise',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
              ),
              SizedBox(height: 8),
              buildDifficultyLevel(),
              SizedBox(height: 8),
              buildWorkouts(),
            ],
          ),
        ),
      );

  Widget buildWorkouts() => GestureDetector(
        onHorizontalDragEnd: swipeFunction,
        child: Column(
          children: exerciseSets
              .where((element) => element.exerciseType == selectedType)
              .map(
                (exerciseSet) => Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: ExerciseSetWidget(exerciseSet: exerciseSet),
                ),
              )
              .toList(),
        ),
      );

  Widget buildDifficultyLevel() => Row(
        children: ExerciseType.values
            .map(
              (type) {
                final name = getExerciseName(type);
                final fontWeight =
                    selectedType == type ? FontWeight.bold : FontWeight.normal;

                return Expanded(
                  child: Center(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => setState(() => selectedType = type),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          name,
                          style: TextStyle(fontWeight: fontWeight, fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                );
              },
            )
            .toList(),
      );

  void swipeFunction(DragEndDetails dragEndDetails) {
    if (dragEndDetails.primaryVelocity == null) return;

    final selectedIndex = ExerciseType.values.indexOf(selectedType);
    final hasNext = selectedIndex < ExerciseType.values.length - 1; // ✅ Fixed
    final hasPrevious = selectedIndex > 0;

    setState(() {
      if (dragEndDetails.primaryVelocity! < 0 && hasNext) {
        selectedType = ExerciseType.values[selectedIndex + 1];
      } else if (dragEndDetails.primaryVelocity! > 0 && hasPrevious) {
        selectedType = ExerciseType.values[selectedIndex - 1];
      }
    });
  }
}
