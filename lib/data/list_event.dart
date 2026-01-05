import '../models/Event.dart';
import '../models/Employer.dart';
import '../models/Materiel.dart';

// 1. Liste de TOUS les employés disponibles (pour la sélection)
List<Employer> listGlobalEmployers = [
  Employer(id: "EMP1", nom: "Alice", salaire: 200, profession: "Serveuse"),
  Employer(id: "EMP2", nom: "Bob", salaire: 500, profession: "DJ"),
  Employer(id: "EMP3", nom: "Charlie", salaire: 800, profession: "Speaker"),
  Employer(id: "EMP4", nom: "Julie", salaire: 300, profession: "Photographe"),
];

// 2. Liste de TOUT le matériel disponible (pour la sélection)
List<Materiel> listGlobalMateriels = [
  Materiel(id: "MAT1", nom: "Table ronde", cout: 15.0),
  Materiel(id: "MAT2", nom: "Sono", cout: 150.0),
  Materiel(id: "MAT3", nom: "Vidéoprojecteur", cout: 300.0),
  Materiel(id: "MAT4", nom: "Chaise Napoléon", cout: 5.0),
];

// 3. Liste des événements existants
List<Event> listEvents = [
  Event(
    id: "EVT001",
    nom: "Mariage Royal",
    dateDeb: "12/05/2026",
    dateFin: "13/05/2026",
    coutTotal: 5000.0,
    employes: [listGlobalEmployers[0], listGlobalEmployers[1]],
    materiels: [listGlobalMateriels[0], listGlobalMateriels[1]],
  ),
  Event(
    id: "EVT002",
    nom: "Conférence Tech",
    dateDeb: "20/06/2026",
    dateFin: "21/06/2026",
    coutTotal: 12000.0,
    employes: [listGlobalEmployers[2]],
    materiels: [listGlobalMateriels[2]],
  ),
];