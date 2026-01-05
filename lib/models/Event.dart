import "../models/Employer.dart";
import "../models/Materiel.dart";

class Event {
  // Variables privées
  String _id;
  String _nom;
  String _dateDeb;
  String _dateFin;
  double _coutTotal;
  List<Employer> _employes;
  List<Materiel> _materiels;

  // 1. Constructeur principal
  Event({
    required String id,
    required String nom,
    required String dateDeb,
    required String dateFin,
    required double coutTotal,
    required List<Employer> employes,
    required List<Materiel> materiels,
  })  : _id = id,
        _nom = nom,
        _dateDeb = dateDeb,
        _dateFin = dateFin,
        _coutTotal = coutTotal,
        _employes = employes,
        _materiels = materiels;

  // 2. Constructeur vide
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

  // --- GETTERS ---
  String get id => _id;
  String get nom => _nom;
  String get dateDeb => _dateDeb;
  String get dateFin => _dateFin;
  double get coutTotal => _coutTotal;
  List<Employer> get employes => _employes;
  List<Materiel> get materiels => _materiels;

  // --- SETTERS ---
  set id(String value) => _id = value;
  set nom(String value) => _nom = value;
  set dateDeb(String value) => _dateDeb = value;
  set dateFin(String value) => _dateFin = value;
  set coutTotal(double value) => _coutTotal = value;
  set employes(List<Employer> value) => _employes = value;
  set materiels(List<Materiel> value) => _materiels = value;
}