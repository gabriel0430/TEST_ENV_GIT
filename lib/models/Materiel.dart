

class Materiel {
  // Variables privées (sans le mot-clé final pour permettre les setters)
  String _id;
  String _nom;
  double _cout;

  // 1. Constructeur principal
  Materiel({
    required String id,
    required String nom,
    required double cout,
  })  : _id = id,
        _nom = nom,
        _cout = cout;

  // 2. Constructeur vide
  factory Materiel.empty() {
    return Materiel(
      id: '',
      nom: '',
      cout: 0.0,
    );
  }

  // --- GETTERS ---
  // Permettent de lire les valeurs privées
  String get id => _id;
  String get nom => _nom;
  double get cout => _cout;

  // --- SETTERS ---
  // Permettent de modifier les valeurs privées
  set id(String value) => _id = value;
  set nom(String value) => _nom = value;
  set cout(double value) => _cout = value;
}