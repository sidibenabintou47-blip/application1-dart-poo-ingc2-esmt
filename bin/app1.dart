import 'package:app1/models/enseignant.dart';
import 'package:app1/models/etudiants.dart';
import 'package:app1/models/services/api_services.dart';

// Fonction principale : c'est le point de départ du programme
// async permet d'utiliser await à l'intérieur de la fonction
// Future<void> signifie que la fonction s'exécute de manière asynchrone
Future<void> main() async {

   // Affiche un message dans la console
  print("Salut le monde !");

  // Création d'un objet : e
  // Etudiants e = Etudiants("45", "Gueye", 2044, 18.5);
  // Etudiants e = Etudiants("Ibrahima", "Gueye", 2044, 18.5);

  // Création d'un objet e à partir de la classe Etudiants
  // On utilise ici un constructeur avec des paramètres nommés
  Etudiants e = Etudiants(
    matricule: 300,
    prenom: "Ibrahima",
    note: 18.5,
    nom: "Gueye",
  );
 // Affiche le prénom de l'étudiant
  print(e.prenom);
   // Affiche le nom de l'étudiant
  print(e.nom);
  print(e.matricule);
   // Affiche la moyenne de l'étudiant
  print(e.moyenne);

// Affiche 100 tirets pour séparer les résultats
  print("-" * 100);

  // Affiche plusieurs informations de l'étudiant sur une seule ligne
  // ${} permet d'insérer une variable ou une propriété dans une chaîne

  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  // Déclare une constante appelée annee dont la valeur est 2026
  // const signifie que la valeur ne peut pas change
  const annee = 2026;
  print("L annee est : $annee");

  print("-" * 100);

 // Modifie la propriété moyenne de l'objet e
  e.moyenne = 18.5;

  // Affiche la nouvelle moyenne
  print(e.moyenne);

  // Affiche les informations de l'objet grâce à sa méthode toString()
  print(e.toString());

  print("-" * 100);

  // Affiche directement l'objet
  // Dart appelle automatiquement sa méthode toString()
  print(e);

  Map<String, dynamic> etudiants = {
    "prenom": "Abdou razak",
    "nom": "ISSAKA",
    "matricule": 5600,
    "moyenne": 18,
    "note": 18.75,
  };

  print("-" * 100);
  print("Affichage du map");

  print(etudiants["prenom"]);
  print(etudiants["nom"]);
  print(etudiants["matricule"]);
  print(etudiants["moyenne"]);
  print(etudiants["note"]);

  Etudiants e2 = Etudiants(
    matricule: etudiants["matricule"],
    prenom: etudiants["prenom"],
    note: etudiants["note"],
    nom: etudiants["nom"],
  );

  print("|" * 100);
  print("La methodeFom Map");

  Etudiants e3 = Etudiants.fromMap(etudiants);

  e3.moyenne = 19;

  print(e3.toString());

  List<Map<String, dynamic>> etudiant = [
    {
      "prenom": "Abdoul razak",
      "nom": "issaka",
      "matricule": 5600,
      "moyenne": 18,
      "note": 18.75,
    },
    {
      "prenom": "Fatima",
      "nom": "Diagne",
      "matricule": 9000,
      "moyenne": 19,
      "note": 17.75,
    },
  ];

  print("|" * 100);
  print("UTILISATION DE FOREACH");

  etudiant.forEach((e) {
    print(Etudiants.fromMap(e).toString());
  });

  print("|" * 100);

  print("UTILISATION DE FOR IN");

  var resultat;

  for (var e in etudiant) {
    print(Etudiants.fromMap(e).toString());
  }

  // Appelle le service API pour récupérer les données depuis Internet
  // await attend la fin de la requête avant de continuer
  // getData est une méthode définie dans Apiservices
  final result = await Apiservices.getData(
    "https://jsonplaceholder.typicode.com/users",
  );

  // Transforme le résultat récupéré en liste de Map
  // Chaque Map représente un utilisateur de l'API
  List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);

  print("|" * 100);
   // Parcourt tous les utilisateurs récupérés depuis l'API
  for (var e in value) {
    print("${e["name"]} ${e["username"]} ${e["email"]}");
  }

  Enseignant en = Enseignant(
    matiere: "IA",
    prenom: "Moustapha",
    nom: "DER",
    matricule: 3900,
  );

  print("|" * 100);
  print(" ${en.matricule} ${en.nom} ${en.prenom} ${en.matiere}");
}
