class Employer {
  final String id;
  final String nom;
  final double salaire;
  final String profession;

  Employer({required this.id, required this.nom, required this.salaire, required this.profession});
}

class Materielle {
  final String id;
  final String nom;
  final double cout;

  Materielle({required this.id, required this.nom, required this.cout});
}

class Event {
  final String id;
  final String nom;
  final String dateDeb;
  final String dateFin;
  final double coutTotal;
  // Listes liées pour le détail
  final List<Employer> employes;
  final List<Materielle> materiels;


  Event({ required this.id,
    required this.nom,
    required this.dateDeb,
    required this.dateFin,
    required this.coutTotal,
    required this.employes,
    required this.materiels,
  });

  factory Event.empty() {
    return Event(
      id: '',
      nom: '',
      dateDeb: '',
      dateFin: '',
      coutTotal: 0.0,
      employes: [],
      materiels: [],
    );
  }
}