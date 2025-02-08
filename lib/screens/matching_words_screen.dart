import 'package:flutter/material.dart';

class MatchingWordsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Matching Words to Images'),
        backgroundColor: Color.fromARGB(255, 244, 184, 5), // Amber color
      ),
      body: Center(
        child: Text(
          'This is the Matching Words to Images game screen.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
