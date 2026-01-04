import 'package:flutter/material.dart';
import '../constants/app_sizes.dart';
import '../constants/app_colors.dart';
import '../models/app_models.dart';

class DetailsEventPage extends StatelessWidget {
  final Event event;
  const DetailsEventPage({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/background.jpg', fit: BoxFit.cover)),
          Container(color: kBackgroundOverlay),
          SafeArea(
              child: SingleChildScrollView(
                  padding: const EdgeInsets.all(kPadding),
                  child: Column(
                      children: [
                      _header(context),
                  const SizedBox(height: 20),

                  // Card RÉSUMÉ (Dates et Coût total du schéma)
                  _glassCard("Résumé", [
                    "Début : ${event.dateDeb}",
                    "Fin : ${event.dateFin}",
                    "Budget Global : ${event.coutTotal} €",
                  ]),

                  // Liste des EMPLOYÉS (Nom, Profession, Salaire)
                  _glassCard("Équipe (Employeurs)", event.employes.map((e) =>
                  "${e.nom} - ${e.profession} (${e.salaire}€)").toList()),

                  // Liste du MATÉRIEL (Nom, Coût)
                  _glassCard("Matériel", event.materiels.map((m) =>
                  "${m.nom} (Prix: ${m.cout}€)").toList()),
        ],
      ),
    ),
    ),
    ],
    ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      children: [
        IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        Expanded(
          child: Text(event.nom, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _glassCard(String title, List<String> items) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blueGrey)),
          const Divider(),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(item, style: const TextStyle(fontSize: 14)),
          )),
        ],
      ),
    );
  }
}