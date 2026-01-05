import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../constants/app_sizes.dart';
import '../constants/app_colors.dart';

class ModifierEventPage extends StatefulWidget {
  final Event event;
  const ModifierEventPage({super.key, required this.event});

  @override
  State<ModifierEventPage> createState() => _ModifierEventPageState();
}

class _ModifierEventPageState extends State<ModifierEventPage> {
  // Déclaration des contrôleurs pour les champs de texte
  late TextEditingController _nomController;
  late TextEditingController _dateDebController;
  late TextEditingController _dateFinController;
  late TextEditingController _coutTotalController;

  @override
  void initState() {
    super.initState();
    // Initialisation des contrôleurs avec les données actuelles de l'event
    _nomController = TextEditingController(text: widget.event.nom);
    _dateDebController = TextEditingController(text: widget.event.dateDeb);
    _dateFinController = TextEditingController(text: widget.event.dateFin);
    _coutTotalController = TextEditingController(text: widget.event.coutTotal.toString());
  }

  @override
  void dispose() {
    // Très important : libérer la mémoire des contrôleurs
    _nomController.dispose();
    _dateDebController.dispose();
    _dateFinController.dispose();
    _coutTotalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Modifier l'événement"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/background.jpg', fit: BoxFit.cover)),
          Container(color: kBackgroundOverlay),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(kPadding),
              child: Column(
                children: [
                  _buildEditField("Nom de l'événement", _nomController, Icons.edit),
                  _buildEditField("Date de début", _dateDebController, Icons.calendar_today),
                  _buildEditField("Date de fin", _dateFinController, Icons.calendar_view_day),


                  const SizedBox(height: 30),

                  const Text(
                    "Note : Les listes d'employés et de matériels seront gérables dans la prochaine étape.",
                    style: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget générique pour créer un champ de saisie stylisé
  Widget _buildEditField(String label, TextEditingController controller, IconData icon, {bool isNumber = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          icon: Icon(icon, color: Colors.blueGrey),
          labelText: label,
          border: InputBorder.none,
        ),
      ),
    );
  }
}