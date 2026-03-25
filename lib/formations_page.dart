import 'package:flutter/material.dart';
import 'footer_widget.dart';
import 'details_page.dart';
import 'constants.dart'; // Importe ton fichier de couleurs
class FormationsPage extends StatelessWidget {
  const FormationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Couleurs officielles de l'UTS
    const Color kPrimaryBlue = Color(0xFF0D47A1);
    const Color utsGold = Color(0xFFD4AF37);

    // Données de tes 03 UFR (SEG, SJP, ST)
    final List<Map<String, String>> ufrList = [
      {
        "sigle": "UFR/SEG",
        "nom": "Sciences Économiques et de Gestion",
        "filieres": "• Économie\n• Gestion\n• Économie Appliquée",
        "acces": "Baccalauréat séries C, D, G2.",
        "formule": "Moyenne = (Moyenne Générale + Mathématiques) / 2",
        "contact": "Tél: (+226) 25 37 66 11",
      },
      {
        "sigle": "UFR/SJP",
        "nom": "Sciences Juridiques et Politiques",
        "filieres": "• Droit Privé\n• Droit Public\n",
        "acces": "Baccalauréat toutes séries.",
        "formule": "Moyenne = (Moyenne Générale + Français + Philo) / 3",
        "contact": "Email: sjp@uts.bf",
      },
      {
        "sigle": "UFR/ST",
        "nom": "Sciences et Techniques",
        "filieres": "• Mathématiques\n• Physique énergétique et renouvellable(PER)\n• Analyse Physico-Chimie(APC)\n• Informatique\n• LIME-LISE\n• Hydrogéologie",
        "acces": "Baccalauréat séries C, D, E.",
        "formule": "Moyenne = (Moyenne Générale + (Maths x 2) + Physique) / 4",
        "contact": "Tél: (+226) 25 36 99 60",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("NOS FORMATIONS"),
        backgroundColor: kPrimaryBlue,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Titre de section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.grey[100],
              child: const Text(
                "L'Université dispose de trois (03) UFR :",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
            ),

            // La boucle corrigée (plus besoin d'index !)
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: ufrList.map((ufr) {
                  return _buildUfrCard(
                    context,
                    ufr, // On passe l'objet ufr directement
                    kPrimaryBlue, // On ajoute le vert qui manquait
                    utsGold,
                  );
                }).toList(),
              ),
            ),

            // LE FOOTER
            const UTSFooter(),
          ],
        ),
      ),
    );
  }

  // Widget des cartes corrigé
  Widget _buildUfrCard(
      BuildContext context, Map<String, String> ufr, Color green, Color gold) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailsPage(
                title: ufr["sigle"]!,
                content: """
UNITÉ DE FORMATION ET DE RECHERCHE :
${ufr["nom"]}

-------------------------------------------
🎓 FILIÈRES DISPONIBLES :
${ufr["filieres"]}

-------------------------------------------
📝 CONDITIONS D'ACCÈS :
${ufr["acces"]}

-------------------------------------------
🔢 CALCUL DE LA MOYENNE D'ACCÈS :
${ufr["formule"]}

-------------------------------------------
📞 CONTACTS :
${ufr["contact"]}
                """,
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              // Icône stylisée (Prend la 1ère lettre du nom de l'UFR)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: green.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  ufr["sigle"]!.split('/')[1][0], // Prend 'S' pour SEG, ST ou SJP
                  style: TextStyle(
                      color: green, fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),
              const SizedBox(width: 20),
              // Textes
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ufr["sigle"]!,
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: green),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      ufr["nom"]!,
                      style:
                      const TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              // Petite flèche dorée
              Icon(Icons.arrow_forward_ios, color: gold, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}