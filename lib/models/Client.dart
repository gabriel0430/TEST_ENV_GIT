import 'Event.dart';

class Client {
  // Variables privées
  int _id;
  String _nom;
  String _hash;
  List<Event> _event;

  // 1. Constructeur principal
  Client({
    required int id,
    required String nom,
    required String hash,
    required List<Event> event,
  })  : _id = id,
        _nom = nom,
        _hash = hash,
        _event = event;

  // 2. Constructeur vide (initialise avec des valeurs par défaut)
  factory Client.empty() {
    return Client(
      id: 0,
      nom: '',
      hash: '',
      event: [],
    );
  }

  // --- GETTERS ---
  int get id => _id;
  String get nom => _nom;
  String get hash => _hash;
  List<Event> get event => _event;

  // --- SETTERS ---
  set id(int value) => _id = value;
  set nom(String value) => _nom = value;
  set hash(String value) => _hash = value;
  set event(List<Event> value) => _event = value;
}