import 'package:flutter/material.dart';
import 'screens/lockscreen_page.dart';
import 'screens/home_page.dart';
import 'screens/second_page.dart';
import 'screens/accueil_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Test Env',
      debugShowCheckedModeBanner: false,
      // Routes nommées
      routes: {
        '/lock': (context) => const LockScreenPage(),
        '/home': (context) => const AccueilPage(),
        '/second': (context) => const SecondPage(),
      },
      initialRoute: '/lock', // page de démarrage
    );
  }
}
