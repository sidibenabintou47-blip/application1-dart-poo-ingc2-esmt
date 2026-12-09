class Etudiants {
  //late String prenom;
  //late String nom;
  //late int matricule;
  //late double _moyenne; //private: _

  //final String prenom;
  //final String nom;
  //final int matricule;
  // double _moyenne = 0;

  String prenom;
  String nom;
  int matricule;
  double _moyenne = 0;
  double note;

  //constructeur argument positionnel
  // Etudiants(this.prenom, this.nom, this.matricule, this._moyenne);

  // constructeur argument nommé
  Etudiants({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this.note,
  });

  //double get moyenne => _moyenne;
  double get moyenne {
    return _moyenne;
  }

  set moyenne(double x) {
    if (x >= 0 && x <= 20) {
      _moyenne = x;
    } else
      print("La moyenne doit être comprise 0 et 20");
  }

  @override
  String toString() {
    // TODO: implement toString
    return "matricule : $matricule $prenom $nom a $_moyenne de moyenne";
  }

  static Etudiants fromMap(Map<String, dynamic> et) {
    return Etudiants(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      note: et["note"],
    );
  }
}
