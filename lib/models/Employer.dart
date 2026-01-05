

class Employer {
  final String id;
  final String nom;
  final double salaire;
  final String profession;

  Employer({
    required this.id,
    required this.nom,
    required this.salaire,
    required this.profession
  });

  // Constructeur pour un employé "vide"
  factory Employer.empty() {
    return Employer(
      id: '',
      nom: '',
      salaire: 0.0,
      profession: '',
    );
  }
}