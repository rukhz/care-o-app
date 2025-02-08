import '/screens/meditation_screen.dart';
import '/screens/nutrition_screen.dart';
import '/screens/medication_reminders_screen.dart';
import '/screens/health_tracking_screen.dart';
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/entertainment_screen.dart';
import 'screens/health_wellness_screen.dart';
import 'screens/devotional_screen.dart';
import 'screens/fitness_screen.dart';
import 'screens/guardian.dart';
import 'screens/social_connections_screen.dart';
import 'screens/post_sharing_screen.dart';
import 'screens/games_screen.dart';
import 'screens/music_screen.dart';
import 'screens/movies_screen.dart';
import 'package:firebase_core/firebase_core.dart';
//import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(CareoApp());
}

class CareoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareO',
      theme: ThemeData(
        primarySwatch: Colors.amber,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 244, 184, 5),
          titleTextStyle: TextStyle(
            color: Color.fromARGB(255, 5, 5, 5),
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      initialRoute: '/home',
      routes: {
        '/home': (context) => HomeScreen(),
        '/health_wellness': (context) => HealthWellnessScreen(),
        '/entertainment': (context) => EntertainmentScreen(),
        '/devotional': (context) => DevotionalScreen(),
        '/fitness': (context) => FitnessScreen(),
        '/guardian': (context) => GuardianScreen(),
        '/social_connections': (context) => SocialConnectionsScreen(),
        '/postSharing': (context) => PostSharingScreen(),
        '/games': (context) => GamesScreen(),
        '/music': (context) => MusicScreen(),
        '/movies': (context) => MoviesScreen(),
        '/meditation': (context) => MeditationScreen(),
        '/nutrition': (context) => NutritionScreen(),
        '/medication_reminders': (context) => MedicationRemindersScreen(),
        '/health_tracking': (context) => HealthTrackingScreen(),
      },
    );
  }
}
