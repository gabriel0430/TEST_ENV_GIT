import 'package:flutter/material.dart';
import 'screens/CreerEventPage.dart';

// 1. Imports des modèles (Directs, sans passer par app_models)
import 'models/Event.dart';
import 'models/Materiel.dart';
import 'models/Employer.dart';

// 2. Imports des pages
import 'screens/ModifierEventPage.dart';
import 'screens/lockscreen_page.dart';
import 'screens/second_page.dart';
import 'screens/accueil_page.dart';

// 3. Instance de test globale
final Event eventTest = Event(
  id: "test_01",
  nom: "Séminaire Tech 2026",
  dateDeb: "15/03/2026",
  dateFin: "17/03/2026",
  coutTotal: 2500.0,
  employes: [
    Employer(id: "e1", nom: "Alice", salaire: 200.0, profession: "Conférencière"),
  ],
  materiels: [
    Materiel(id: "m1", nom: "Projecteur 4K", cout: 450.0),
  ],
);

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

      // Page de démarrage (Assure-toi que cette page existe bien dans tes fichiers)
      initialRoute: '/test',

      // 4. Table des routes
      routes: {
        '/lock': (context) => const LockScreenPage(),
        '/home': (context) => const AccueilPage(),
        '/second': (context) => const SecondPage(),

        // Cette route reçoit l'objet eventTest défini plus haut
        '/test': (context) => CreerEventPage(),
      },
    );
  }
}