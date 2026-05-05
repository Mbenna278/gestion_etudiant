import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import '../services/etudiant_service.dart';
import '../widgets/etudiant_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //Le service qui gere la logique
  final EtudiantService _service = EtudiantService();

  //Controleur pour les champs de texte
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  //Libere la memoire quand la page se ferme

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  //Afficher un message SnackBar
  void _afficherMessage(String message, {bool erreur = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: erreur ? Colors.red : Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  //Ouvrir la boite de dialogue pour ajouter un etudiant
  void _ouvrirFormulaire() {
    //vider les champs
    _nomController.clear();
    _prenomController.clear();
    _notesController.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Ajouter un etudiant"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(
                labelText: "Nom",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _prenomController,
              decoration: const InputDecoration(
                labelText: "Prenom",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: "Notes (ex: 12, 14, 3, 15)",
                border: OutlineInputBorder(),
                hintText: "Separer par des virgules",
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () {
              final erreur = _service.ajouterEtudiant(
                nom: _nomController.text,
                prenom: _prenomController.text,
                notesTexte: _notesController.text,
              );

              if (erreur != null) {
                _afficherMessage(erreur, erreur: true);
              } else {
                Navigator.pop(context);
                setState(() {});
                _afficherMessage("Etudiant ajoute avec succes !");
              }
            },
            child: const Text("Ajouter"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final etudiants = _service.etudiants;

    return Scaffold(
      appBar: AppBar(title: const Text(" Gestion Etudiants")),
      body: etudiants.isEmpty
          ? const Center(
              child: Text(
                "Aucun etudiant pour le moment. \nAppuyer sur + pour en ajouter.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: etudiants.length,
              itemBuilder: (context, index) {
                return EtudiantCard(etudiant: etudiants[index]);
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: _ouvrirFormulaire,
        tooltip: "Ajouter un etudiant",
        child: const Icon(Icons.add),
      ),
    );
  }
  
}
