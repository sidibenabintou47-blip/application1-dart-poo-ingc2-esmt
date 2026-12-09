abstract class Personne {
  final String prenom;
  final String nom;
  final int matricule;
  
  // Constructeur de la classe Personne
  // Il permet d'initialiser les trois propriétés
  // required signifie que chaque paramètre est obligatoire
  // this.prenom permet d'affecter directement le paramètre à la propriété
  Personne({required this.prenom, required this.nom, required this.matricule});

  // Déclare une méthode abstraite getPrenom()
  // Elle ne possède pas de corps : aucune instruction entre { }
  // Les classes filles devront obligatoirement l'implémenter
  String getPrenom();
  
  // Déclare une méthode abstraite getNom()
  // Elle devra également être implémentée dans les classes filles
  String getNom();
}
