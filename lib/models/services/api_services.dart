
// Importe la bibliothèque dart:convert
// Elle permet notamment de convertir les données JSON en objets Dart
import 'dart:convert';
// Importe le package http
// Il permet d'effectuer des requêtes HTTP vers une API
// as http signifie qu'on utilisera le nom http pour accéder à ses fonctionnalités
import 'package:http/http.dart' as http;

class Apiservices {

  // Déclare une méthode statique appelée getData
  // static signifie qu'on peut appeler cette méthode sans créer un objet
  // dynamic signifie que le type de retour peut être différent
  // String url représente l'adresse de l'API à contacter
  // async permet d'utiliser await dans cette méthode
  static dynamic getData(String url) async {
    // try permet d'exécuter un bloc d'instructions en surveillant les erreurs
    try {
      // Envoie une requête HTTP GET à l'adresse indiquée
      // Uri.parse(url) transforme le texte de l'URL en objet Uri
      // await attend la réponse du serveur avant de continuer
      var response = await http.get(Uri.parse(url));

      // Envoie une requête HTTP GET à l'adresse indiquée
      // Uri.parse(url) transforme le texte de l'URL en objet Uri
      // await attend la réponse du serveur avant de continuer
      if (response.statusCode == 200) {
        var value = jsonDecode(response.body);
        return value;

      } else {
        // Si le code HTTP est différent de 200, déclenche une erreur
        // statusCode représente le code de réponse du serveur
        // reasonPhrase représente la description associée à ce code
        throw ("code : ${response.statusCode} Raison : ${response.reasonPhrase}");
      }
    } catch (e, stackTrace) {
      print("$e $stackTrace");
    }
  }
}
