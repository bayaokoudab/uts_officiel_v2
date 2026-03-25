import 'package:flutter/material.dart';
import 'details_page.dart';
import 'footer_widget.dart';
import 'constants.dart'; // Importe ton fichier de couleurs

class VieCampusPage extends StatelessWidget {
  const VieCampusPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color kPrimaryBlue = Color(0xFF0D47A1);
    const Color utsGold = Color(0xFFD4AF37);

    // Liste des services réels du campus
    final List<Map<String, dynamic>> campusServices = [
      {
        "titre": "Restauration (RU)",
        "desc": "Gestion des tickets et menus du CENOU.",
        "image": "assets/img_7.png",
        "details": "Le Restaurant Universitaire (RU) est situé au cœur du campus.\n\n- Déjeuner : 10h00 - 14h00\n- Dîner : 17H00 - 19h00\n\nPrix du ticket : 100 FCFA (étudiant)."
      },
      {
        "titre": "Logement & Cités",
        "desc": "Cités universitaires et vie en résidence.",
        "image": "assets/img_1.png",
        "details": "L'UTS dispose de résidences gérées par le CENOU.\n\nLes demandes de chambre se font en ligne sur la plateforme du CENOU après l'inscription pédagogique."
      },
      {
        "titre": "Sport et Culture",
        "desc": "Clubs de foot, basket et activités culturelles.",
        "image": "assets/img_3.png",
        "details": "L'université possède plusieurs équipes sportives (Les Galactiques de l'UTS).\n\nActivités disponibles :\n- Football\n- Handball\n- Athlétisme\n- Club de Débat et Théâtre."
      },
      {
        "titre": "Santé",
        "desc": "Centre médical de l'université.",
        "image": "assets/img_4.png",
        "details": "L'infirmerie de l'UTS est ouverte 24h/24 pour les urgences.\n\nSituée près de l'administration, elle assure les premiers soins et les consultations de base."
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("VIE DU CAMPUS"),
        backgroundColor: kPrimaryBlue,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Petite bannière visuelle
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: kPrimaryBlue.withOpacity(0.1),
                border: const Border(bottom: BorderSide(color: utsGold, width: 2)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.diversity_3, color: kPrimaryBlue, size: 40),
                  SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      "Bienvenue sur votre campus !\nDécouvrez les services à votre disposition.",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),

            // Génération des cartes de service
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: campusServices.map((service) {
                  return _buildServiceCard(context, service, kPrimaryBlue, utsGold);
                }).toList(),
              ),
            ),

            const UTSFooter(),
          ],
        ),
      ),
    );
  }

  // Fonction pour construire chaque ligne de service
  Widget _buildServiceCard(BuildContext context, Map<String, dynamic> item, Color green, Color gold) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(item["icon"], color: green),
        title: Text(item["titre"], style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(item["desc"]),
        trailing: Icon(Icons.arrow_forward, color: gold, size: 18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailsPage(
                title: item["titre"],
                content: item["details"],
              ),
            ),
          );
        },
      ),
    );
  }
}