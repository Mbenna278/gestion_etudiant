import '../models/etudiant.dart';

class EtudiantService 
{
  //Liste  interne
  final List<Etudiant> _etudiants = [
    Etudiant(nom: "Diagne", prenom: "Mbene", notes: [10, 17, 15, 14]),
    Etudiant(nom: "Balde", prenom: "Abdoulaye", notes: [18, 16, 12, 10]),
    Etudiant(nom: "Fall", prenom: "Fatou", notes: [16, 9, 10, 8]),
    Etudiant(nom: "Syll", prenom: "Ndeye Khady", notes: [14, 12, 10, 8]),
    Etudiant(nom: "Diasse", prenom: "Djibril", notes: [13, 18.5, 10, 5]),
  ];

  //Getter pour acceder a la liste
  List<Etudiant> get etudiants => List.unmodifiable(_etudiants);

  //Validation des notes
  String? validerNotes(String notesTexte) {
    if (notesTexte.trim().isEmpty) {
      return "Veuillez saisir au moins une note";
    }

    final parties = notesTexte.split(',');
    for (String partie in parties) {
      final valeur = double.tryParse(partie.trim());
      if (valeur == null) {
        return "\" ${partie.trim()}\" n'est pas un nombre valide.";
      }
      if (valeur < 0 || valeur > 20) {
        return "Les notes doivent être comprises entre 0 et 20.";
      }
    }
    return null;
  }
  // Ajout d'un nouvel etudiant
  //Retourne une erreur (String) ou null si success
  String? ajouterEtudiant({
    required String nom,
    required String prenom,
    required String notesTexte,
  }) {
    //Validation du nom
    if (nom.trim().isEmpty) 
      return "Veuillez saisir un nom";
    
    //Validation du prenom
    if (prenom.trim().isEmpty) 
      return "Veuillez saisir un prenom";
    
    //Validation des notes
    final erreurNotes = validerNotes(notesTexte);
    if (erreurNotes != null) 
      return erreurNotes;

      //Conversion des notes
        final notes = notesTexte
            .split(',')
            .map((n) => double.parse(n.trim()))
            .toList();

        //Ajout a la liste
        _etudiants.add(Etudiant(
          nom: nom.trim(),
          prenom: prenom.trim(),
          notes: notes,
        ));
        return null;
    }
}