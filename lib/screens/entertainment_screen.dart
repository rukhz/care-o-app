import 'package:flutter/material.dart';
import './helpline_screen.dart';
import './post_sharing_screen.dart'; // Import PostSharingScreen
import './games_screen.dart'; // Import GamesScreen
import './music_screen.dart'; // Import MusicScreen
import './movies_screen.dart'; // Import MoviesScreen

class EntertainmentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Entertainment',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            fontFamily: 'Roboto',
            color: Color.fromARGB(255, 5, 5, 5),
          ),
        ),
        backgroundColor: Color.fromARGB(255, 244, 184, 5), // Amber color
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Post Sharing
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: _buildListTile(
                context,
                icon: Icons.share,
                title: 'Post Sharing',
                subtitle: 'Share updates with friends and family.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PostSharingScreen(),
                    ),
                  );
                },
              ),
            ),
            // Games
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: _buildListTile(
                context,
                icon: Icons.videogame_asset,
                title: 'Games',
                subtitle: 'Play engaging games for mental stimulation.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GamesScreen(),
                    ),
                  );
                },
              ),
            ),
            // Music
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: _buildListTile(
                context,
                icon: Icons.music_note,
                title: 'Music',
                subtitle: 'Enjoy personalized playlists,soothing tracks.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MusicScreen(),
                    ),
                  );
                },
              ),
            ),
            // Movies
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: _buildListTile(
                context,
                icon: Icons.movie,
                title: 'Movies',
                subtitle: 'Watch classic movies for entertainment.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MoviesScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color:
            Color.fromARGB(255, 244, 184, 5), // Amber color for bottom navbar
        shape: const CircularNotchedRectangle(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.home, color: Colors.black, size: 30),
                onPressed: () {
                  Navigator.pushNamed(context, '/home');
                },
              ),
              IconButton(
                icon: const Icon(Icons.help_outline,
                    color: Colors.black, size: 30),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HelplineScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to build ListTile with common styling
  Widget _buildListTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.4),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3), // Changes the position of the shadow
            ),
          ],
        ),
        child: ListTile(
          leading: Icon(icon, size: 40), // Larger Icon
          title: Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 5, 5, 5),
            ),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(
              fontSize: 18,
              color: Color.fromARGB(255, 5, 5, 5),
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
