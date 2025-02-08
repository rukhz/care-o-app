import 'package:flutter/material.dart';
import '/screens/spot_the_difference_screen.dart';
import '/screens/coloring_book_screen.dart';
import '/screens/matching_words_screen.dart';
import '/screens/memory_matching_screen.dart';
// Import the 2048 main screen

class GamesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Games',
          style: TextStyle(fontSize: 28), // Adjusting title font size
        ),
        backgroundColor: Color.fromARGB(255, 244, 184, 5), // Amber color
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 35.0, // Top padding for spacing above the AppBar
          horizontal: 2.0, // Horizontal padding for proper spacing
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: GridView.count(
                crossAxisCount: 2, // Two columns for two rows of games
                childAspectRatio: 1.0, // Aspect ratio for better card display
                padding: EdgeInsets.all(8.0),
                children: [
                  _GameCard(
                    title: 'Spot the Difference',
                    icon: Icons.image,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => SpotTheDifferenceScreen()),
                      );
                    },
                  ),
                  _GameCard(
                    title: 'Coloring Book',
                    icon: Icons.brush,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ColoringBookScreen()),
                      );
                    },
                  ),
                  _GameCard(
                    title: 'Matching Words to Images',
                    icon: Icons.text_fields,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MatchingWordsScreen()),
                      );
                    },
                  ),
                  _GameCard(
                    title: 'Memory Matching',
                    icon: Icons.memory,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MemoryMatchingScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.0), // Space between the two rows of game cards
          ],
        ),
      ),
    );
  }
}

// Widget for each game card
class _GameCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _GameCard(
      {required this.title, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8.0),
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 60, color: Colors.amber),
            SizedBox(height: 20.0),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
