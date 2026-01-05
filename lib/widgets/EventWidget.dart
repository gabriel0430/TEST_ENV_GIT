import 'package:flutter/material.dart';
import 'package:test_env/screens/CreerEventPage.dart';
import '../models/app_models.dart';
import '../constants/app_sizes.dart';
import '../services/modifier_db.dart';


class EventWidget extends StatelessWidget {
  final Event event;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const EventWidget({
    super.key,
    required this.event,
    required this.isExpanded,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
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
            // --- EN-TÊTE TOUJOURS VISIBLE ---
            Row(
              children: [
                const Icon(Icons.calendar_today, color: Colors.blueGrey),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    event.nom, // Utilise le getter .nom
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

            // --- MENU DÉPLIANT ---
            if (isExpanded) ...[
              const Divider(height: 25, thickness: 1, color: Colors.grey),

              Row(
                children: [
                  const Icon(Icons.access_time, size: 16, color: Colors.grey),
                  const SizedBox(width: 5),
                  Text("Début: ${event.dateDeb}", style: const TextStyle(fontSize: 14)),
                ],
              ),
              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Actions : Modifier / Supprimer
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: () {
                          //ModifierDB.modiferEvent(event.id, "Modification...");
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: onDelete, // On utilise le callback parent
                      ),
                    ],
                  ),

                  // Bouton Détails
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreerEventPage(),
                        ),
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
  }
}