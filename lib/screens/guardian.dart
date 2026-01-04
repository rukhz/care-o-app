import 'package:flutter/material.dart';
import './helpline_screen.dart';
import '../screens/breathing_streak_service.dart';

class GuardianScreen extends StatefulWidget {
  @override
  _GuardianScreenState createState() => _GuardianScreenState();
}

class _GuardianScreenState extends State<GuardianScreen> {
  final BreathingStreakService _streakService = BreathingStreakService();
  int streakCount = 0;
  int totalSessions = 0;
  String lastSessionDate = "No sessions yet";

  @override
  void initState() {
    super.initState();
    _fetchBreathingData();
  }

  Future<void> _fetchBreathingData() async {
    var data = await _streakService.getUserBreathingData();
    if (data != null) {
      setState(() {
        streakCount = data['streakCount'] ?? 0;
        totalSessions = data['totalSessions'] ?? 0;
        lastSessionDate = data['lastSessionDate'] ?? "No sessions yet";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Guardian Control",
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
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
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade100, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildGuardianOption(
                  icon: Icons.spa,
                  title: "Breathing Exercise Progress",
                  subtitle: "Monitor user's breathing exercise streak",
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Breathing Exercise Progress"),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("🔥 Streak: $streakCount days",
                                style: TextStyle(fontSize: 18)),
                            Text("📅 Last Session: $lastSessionDate",
                                style: TextStyle(fontSize: 16)),
                            Text("🧘‍♂️ Total Sessions: $totalSessions",
                                style: TextStyle(fontSize: 16)),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Close"),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                _buildGuardianOption(
                  icon: Icons.medication,
                  title: "Manage Medication Reminders",
                  subtitle: "View and set reminders for medicines",
                  onTap: () =>
                      Navigator.pushNamed(context, '/medication_reminders'),
                ),
                _buildGuardianOption(
                  icon: Icons.music_note,
                  title: "Devotional Music & Prayers",
                  subtitle: "Listen to prayers and devotional songs",
                  onTap: () => Navigator.pushNamed(context, '/devotional'),
                ),
                _buildGuardianOption(
                  icon: Icons.library_music,
                  title: "Entertainment Music",
                  subtitle: "Access and manage entertainment music",
                  onTap: () => Navigator.pushNamed(context, '/music'),
                ),
                _buildGuardianOption(
                  icon: Icons.checklist,
                  title: "Medication Intake Details",
                  subtitle: "Track medication consumption records",
                  onTap: () =>
                      Navigator.pushNamed(context, '/medication_intake'),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Color.fromARGB(255, 255, 153, 51), // Orange-Gold (Solid)
        shape: const CircularNotchedRectangle(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.home, color: Colors.black, size: 32),
                onPressed: () {
                  Navigator.pushNamed(context, '/home');
                },
              ),
              IconButton(
                icon: Icon(Icons.help_outline, color: Colors.black, size: 32),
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

  Widget _buildGuardianOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, size: 32, color: Colors.orange),
        title: Text(
          title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey.shade600),
        onTap: onTap,
      ),
    );
  }
}
