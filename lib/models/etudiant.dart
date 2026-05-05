enum Statut { admis, ajourne }

class Etudiant {
  String nom;
  String prenom;
  List<double> notes;

  Etudiant({
    required this.nom,
    required this.prenom,
    required this.notes,
  });

  double get moyenne {
    if (notes.isEmpty) 
      return 0;
    
    double somme = 0;
    for (double note in notes) {
      somme += note;
    }
    return somme / notes.length;
  }

  Statut get statut {
    return moyenne >= 10 ? Statut.admis : Statut.ajourne;
  }
}
