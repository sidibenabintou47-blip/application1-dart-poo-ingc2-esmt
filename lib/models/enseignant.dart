import 'package:app1/models/personne.dart';

class Enseignant extends Personne {
  // Déclare une propriété matiere de type String
  // final signifie que sa valeur ne pourra plus être modifiée après initialisation
  final String matiere;

  Enseignant({
     // Récupère le prénom et le transmet au constructeur parent Personne
    required super.prenom,
    // Récupère le nom et le transmet au constructeur parent Personne
    required super.nom,
    required super.matricule,
  
    // this.matiere initialise directement la propriété de la classe Enseignant
    required this.matiere,
  });

  @override
  String getNom() {
    // TODO: implement getNom
    return this.nom;
  }

  @override
  String getPrenom() {
    // TODO: implement getPrenom
    return this.prenom;
  }
}
