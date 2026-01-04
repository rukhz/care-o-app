import 'package:flutter/material.dart';
import 'prayers_screen.dart';
import 'devotional_music_screen.dart';
import 'quotes_screen.dart';

class DevotionalScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Devotion",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 255, 223, 88), // Light Yellow
                  Color.fromARGB(255, 255, 153, 51), // Orange-Gold
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          elevation: 4,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black,
            tabs: [
              Tab(icon: Icon(Icons.book), text: "Prayers"),
              Tab(icon: Icon(Icons.music_note), text: "Devotion songs"),
              Tab(icon: Icon(Icons.format_quote), text: "Quotes"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            PrayersScreen(),
            DevotionalMusicScreen(),
            QuotesScreen(),
          ],
        ),
        bottomNavigationBar: BottomAppBar(
          color: Color.fromARGB(255, 255, 153, 51), // Orange-Gold (Solid)
          shape: const CircularNotchedRectangle(),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Icon(Icons.home, color: Colors.black, size: 30),
                  onPressed: () {
                    Navigator.pushNamed(context, '/home');
                  },
                ),
                IconButton(
                  icon: Icon(Icons.help_outline, color: Colors.black, size: 30),
                  onPressed: () {
                    Navigator.pushNamed(context, '/helpline');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
