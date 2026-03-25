import 'package:flutter/material.dart';
import 'constants.dart'; // Ton fichier de couleurs
import 'footer_widget.dart';
import 'details_page.dart';

class RecherchePage extends StatelessWidget {
  const RecherchePage({super.key});

  @override
  Widget build(BuildContext context) {
    // On utilise tes constantes globales
    const Color kPrimaryColor = Color(0xFF0D47A1);
    const Color utsGold = Color(0xFFD4AF37);

    final List<Map<String, dynamic>> rechercheItems = [
      {
        "titre": "Laboratoires de Recherche",
        "desc": "Découvrez les centres de recherche de l'UTS.",
        "icon": Icons.biotech,
        "content": "L'UTS compte plusieurs laboratoires d'excellence :\n\n- CEDRES (Économie)\n- Laboratoire de Mathématiques et Informatique\n- Centre d'Études Juridiques.\n\nCes centres accueillent les doctorants et chercheurs."
      },
      {
        "titre": "Bibliothèque Numérique",
        "desc": "Accès aux thèses, mémoires et revues.",
        "icon": Icons.menu_book,
        "content": "Accédez à des milliers de ressources en ligne.\n\nConsultez les banques de données scientifiques internationales et les archives des mémoires soutenus à l'UTS."
      },
      {
        "titre": "Écoles Doctorales",
        "desc": "Informations sur les cycles de Doctorat.",
        "icon": Icons.workspace_premium,
        "content": "L'inscription en doctorat nécessite l'approbation d'un directeur de thèse et d'un laboratoire de rattachement.\n\nDomaines : SEG, SJP, ST."
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("RECHERCHE & INNOVATION"),
        backgroundColor: kPrimaryColor,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // En-tête stylisé
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: kPrimaryColor.withOpacity(0.05),
                border: const Border(bottom: BorderSide(color: utsGold, width: 3)),
              ),
              child: const Column(
                children: [
                  Icon(Icons.science, size: 50, color: kPrimaryColor),
                  SizedBox(height: 10),
                  Text(
                    "Pôle Scientifique de l'UTS",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kPrimaryColor),
                  ),
                ],
              ),
            ),

            // Liste des items de recherche
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: rechercheItems.map((item) {
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: kPrimaryColor,
                        child: Icon(item["icon"], color: Colors.white, size: 20),
                      ),
                      title: Text(item["titre"], style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(item["desc"]),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: utsGold),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailsPage(
                              title: item["titre"],
                              content: item["content"],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const UTSFooter(), // Il sera noir comme tu l'as configuré !
          ],
        ),
      ),
    );
  }
}