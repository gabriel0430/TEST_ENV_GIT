import 'package:flutter/material.dart';
import '../models/Event.dart';
import '../models/Employer.dart';
import '../models/Materiel.dart';

import '../widgets/selection_tiles.dart';
import '../widgets/selection_lists.dart';
// Assure-toi aussi d'avoir tes data
import '../data/list_event.dart';


class CreerEventPage extends StatefulWidget {
  const CreerEventPage({super.key});

  @override
  State<CreerEventPage> createState() => _CreerEventPageState();
}

class _CreerEventPageState extends State<CreerEventPage> {
  final _nomCtrl = TextEditingController();
  final _debCtrl = TextEditingController();
  final _finCtrl = TextEditingController();

  List<Employer> _selectedEmployers = [];
  List<Materiel> _selectedMateriels = [];

  // Calcul dynamique du prix total
  double get _totalCout {
    double total = 0;
    for (var m in _selectedMateriels) { total += m.cout; }
    for (var e in _selectedEmployers) { total += e.salaire; }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nouvel Événement")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(controller: _nomCtrl, decoration: const InputDecoration(labelText: "Nom")),
            TextField(controller: _debCtrl, decoration: const InputDecoration(labelText: "Date Début")),
            TextField(controller: _finCtrl, decoration: const InputDecoration(labelText: "Date Fin")),

            const SizedBox(height: 20),
            const Text("Sélectionner l'Équipe :", style: TextStyle(fontWeight: FontWeight.bold)),
            EmployerSelectionList(
              allEmployers: listGlobalEmployers, // Ta liste de base
              selectedEmployers: _selectedEmployers,
              onToggle: (emp) => setState(() {
                _selectedEmployers.contains(emp) ? _selectedEmployers.remove(emp) : _selectedEmployers.add(emp);
              }),
            ),

            const SizedBox(height: 20),
            const Text("Sélectionner le Matériel :", style: TextStyle(fontWeight: FontWeight.bold)),
            // Ici tu utiliserais le MaterielSelectionList (similaire à l'employeur)

            const Divider(height: 40),
            Text("Prix Total estimé : $_totalCout €",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),

            ElevatedButton(
              onPressed: () {
                // Créer l'objet final
                Event nouvelEvent = Event(
                  id: DateTime.now().toString(),
                  nom: _nomCtrl.text,
                  dateDeb: _debCtrl.text,
                  dateFin: _finCtrl.text,
                  coutTotal: _totalCout,
                  employes: _selectedEmployers,
                  materiels: _selectedMateriels,
                );
                Navigator.pop(context, nouvelEvent);
              },
              child: const Text("CRÉER L'ÉVÉNEMENT"),
            )
          ],
        ),
      ),
    );
  }
}