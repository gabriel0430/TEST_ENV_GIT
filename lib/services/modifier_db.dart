import '../models/app_models.dart';
import '../data/list_event.dart';

class ModifierDB {
  // Fonction pour supprimer un événement
  static void deleteEvent(String id) {
    // On retire l'événement de la liste globale par son ID
    listEvents.removeWhere((event) => event.id == id);
    print("Événement $id supprimé de la base.");
  }

  // Fonction pour modifier (ici on simule un changement de nom)
  static void modiferEvent(String id, String nouveauNom) {
    int index = listEvents.indexWhere((event) => event.id == id);
    if (index != -1) {
      // Dans un cas réel, on mettrait à jour les données en DB ici
      print("Événement $id modifié avec le nom : $nouveauNom");
    }
  }
}