import 'package:flutter/material.dart';
import '../models/etudiant.dart';

class EtudiantCard extends StatelessWidget {
  final Etudiant etudiant;

  const EtudiantCard({super.key, required this.etudiant});

  @override
  Widget build(BuildContext context) {
    final estAdmis = etudiant.statut == Statut.admis;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: estAdmis ? Colors.green : Colors.red,
          child: Text(

            etudiant.nom[0],
            style: const TextStyle(color: Colors.white),
          ),
        ),
        title: Text(
          etudiant.nom,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
          subtitle: Text(
          "Moyenne : ${etudiant.moyenne.toStringAsFixed(2)} / 20",
        ),
          trailing: Chip(
            label: Text(
               estAdmis ? "Admis" : "Ajourne",
               style: const TextStyle(color: Colors.white),
               ),
               backgroundColor:  estAdmis ? Colors.green : Colors.red,
               ),
      ),
    );
  }
}

       