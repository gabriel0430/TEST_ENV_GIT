import '../models/app_models.dart';

// On crée une liste globale accessible partout dans l'app
List<Event> listEvents = [
  Event(
      id: "EVT001",
      nom: "Mariage Royal",
      dateDeb: "12/05/2026",
      dateFin: "13/05/2026",
      coutTotal: 5000.0,
      employes: [
        Employer(id: "EMP1", nom: "Alice", salaire: 200, profession: "Serveuse"),
        Employer(id: "EMP2", nom: "Bob", salaire: 500, profession: "DJ"),
      ],
      materiels: [
      Materielle(id: "MAT1", nom: "Table ronde", cout: 15.0),
  Materielle(id: "MAT2", nom: "Sono", cout: 150.0),
],
),
Event(
  id: "EVT002",
  nom: "Conférence Tech",
  dateDeb: "20/06/2026",
  dateFin: "21/06/2026",
  coutTotal: 12000.0,
  employes: [
    Employer(id: "EMP3", nom: "Charlie", salaire: 800, profession: "Speaker"),
    ],
  materiels: [
    Materielle(id: "MAT3", nom: "Vidéoprojecteur", cout: 300.0),
    ],
  ),
];