import 'package:flutter/material.dart';
import 'package:test_env/screens/CreerEventPage.dart';
// Imports des constantes pour le style
import '../constants/app_sizes.dart';
import '../constants/app_colors.dart';
// Imports des données et modèles
import '../data/list_event.dart';
import '../models/app_models.dart';
// Imports des services et pages liées
import '../services/modifier_db.dart';
import 'details_event_page.dart';

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  // Variable pour savoir quel événement est actuellement déplié
  int? _expandedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Fond d'écran (Image + Overlay sombre pour le style)
          Positioned.fill(
            child: Image.asset('assets/background.jpg', fit: BoxFit.cover),
          ),
          Container(color: kBackgroundOverlay),

          // 2. Contenu principal
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: kSpacingLarge),
                const Text(
                  "NOS ÉVÉNEMENTS",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: kSpacingMedium),

                // 3. Liste dynamique
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(kPadding),
                    itemCount: listEvents.length,
                    itemBuilder: (context, index) {
                      final event = listEvents[index];
                      final isExpanded = _expandedIndex == index;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            // Si on clique sur celui déjà ouvert, on le ferme, sinon on ouvre l'index cliqué
                            _expandedIndex = isExpanded ? null : index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          margin: const EdgeInsets.only(bottom: kSpacingMedium),
                          padding: const EdgeInsets.all(kPadding),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.85),
                            borderRadius: BorderRadius.circular(kBorderRadius),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Ligne d'en-tête (Toujours visible)
                              Row(
                                children: [
                                  const Icon(Icons.calendar_today, color: Colors.blueGrey),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Text(
                                      event.nom,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    isExpanded ? Icons.expand_less : Icons.expand_more,
                                    color: Colors.blueGrey,
                                  ),
                                ],
                              ),

                              // Menu d'options (Apparaît si isExpanded est vrai)
                              if (isExpanded) ...[
                                const Divider(height: 25, thickness: 1, color: Colors.grey),

                                // Infos rapides
                                Row(
                                  children: [
                                    const Icon(Icons.access_time, size: 16, color: Colors.grey),
                                    const SizedBox(width: 5),
                                    Text("Début: ${event.dateDeb}", style: const TextStyle(fontSize: 14)),
                                  ],
                                ),
                                const SizedBox(height: 10),

                                // Boutons d'actions
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Groupe d'actions Modifier/Supprimer
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit, color: Colors.orange),
                                          onPressed: () {
                                            // Appel de la fonction du fichier modifier_db.dart
                                            //ModifierDB.modiferEvent(event.id, "Modification en cours...");
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text("Événement prêt à être modifié")),
                                            );
                                          },
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete, color: Colors.redAccent),
                                          onPressed: () {
                                            // Action de suppression
                                            //ModifierDB.deleteEvent(event.id);

                                            // On recharge la page en remettant l'index à null pour "fermer" l'item supprimé
                                            setState(() {
                                              _expandedIndex = null;
                                            });

                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text("L'événement '${event.nom}' a été supprimé")),
                                            );
                                          },
                                        ),
                                      ],
                                    ),

                                    // Bouton Détails qui navigue vers la page de détails
                                    ElevatedButton.icon(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => CreerEventPage()                                          ),
                                        );
                                      },
                                      icon: const Icon(Icons.info_outline, size: 18),
                                      label: const Text("DÉTAILS"),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blueGrey,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}