import '/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import './helpline_screen.dart';

class HomeScreen extends StatelessWidget {
  void _navigateTo(BuildContext context, String route) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      route,
      (route) => false, // Clears the navigation stack
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CareO',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            fontFamily: 'Roboto',
            color: Colors.black, // Black text for contrast
          ),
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
        elevation: 4, // Adds slight shadow
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 60),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          title: 'Health & Wellness',
                          onPressed: () {
                            Navigator.pushNamed(context, '/health_wellness');
                          },
                          icon: Icons.health_and_safety,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: CustomButton(
                          title: 'Fitness',
                          onPressed: () {
                            Navigator.pushNamed(context, '/fitness');
                          },
                          icon: Icons.fitness_center,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 60),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          title: 'Social Connections',
                          onPressed: () {
                            Navigator.pushNamed(context, '/social_connections');
                          },
                          icon: Icons.people,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: CustomButton(
                          title: 'Devotion',
                          onPressed: () {
                            Navigator.pushNamed(context, '/devotional');
                          },
                          icon: Icons.self_improvement,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 60),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          title: 'Entertainment',
                          onPressed: () {
                            Navigator.pushNamed(context, '/entertainment');
                          },
                          icon: Icons.theater_comedy,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: CustomButton(
                          title: 'Guardian Control',
                          onPressed: () {
                            Navigator.pushNamed(context, '/guardian');
                          },
                          icon: Icons.security,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        elevation: 4,
        color:
            const Color.fromARGB(255, 255, 153, 51), // ✅ Changed to solid white
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.home, color: Colors.black, size: 30),
                onPressed: () => _navigateTo(context, '/home'),
              ),
              IconButton(
                icon: const Icon(Icons.help_outline,
                    color: Colors.black, size: 30),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HelplineScreen()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
