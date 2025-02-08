import 'package:flutter/material.dart';

class SpotTheDifferenceScreen extends StatefulWidget {
  @override
  _SpotTheDifferenceScreenState createState() =>
      _SpotTheDifferenceScreenState();
}

class _SpotTheDifferenceScreenState extends State<SpotTheDifferenceScreen> {
  // Two similar lists with a simple difference
  List<String> listA = ['Apple', 'Banana', 'Cherry', 'Grape', 'Mango'];
  List<String> listB = [
    'Apple',
    'Banana',
    'Blueberry',
    'Grape',
    'Mango'
  ]; // Difference: "Blueberry"
  List<int> tappedIndices = [];

  int differencesCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Spot the Difference'),
        backgroundColor: Color.fromARGB(255, 244, 184, 5),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tap on the differences:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // Display the two lists side by side
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildListView(listA),
                  _buildListView(listB),
                ],
              ),
            ),

            SizedBox(height: 40),

            // Display the count of differences found
            Text(
              'Differences found: $differencesCount',
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListView(List<String> items) {
    return Expanded(
      child: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          bool isDifference = listB[index] != listA[index];
          bool alreadyTapped = tappedIndices.contains(index);

          return GestureDetector(
            onTap: !alreadyTapped && isDifference
                ? () {
                    setState(() {
                      tappedIndices.add(index);
                      differencesCount++;
                    });
                  }
                : null,
            child: Card(
              margin: EdgeInsets.symmetric(vertical: 4),
              color: alreadyTapped
                  ? Colors.green.shade100
                  : isDifference
                      ? Colors.red.shade100
                      : Colors.grey.shade200,
              child: ListTile(
                title: Text(
                  items[index],
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
