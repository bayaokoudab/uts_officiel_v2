import 'package:flutter/material.dart';
import 'footer_widget.dart';
import 'details_page.dart';
import 'contact_page.dart';
import 'constants.dart'; // Importe ton fichier de couleurs

class UniversitePage extends StatelessWidget {
  const UniversitePage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color kPrimaryBlue = Color(0xFF0D47A1);
    const Color utsGold = Color(0xFFD4AF37);

    // Liste des éléments du menu tirés de ta photo
    final List<String> menuItems = [
      "Présentation",
      "Mot du Président",
      "Hymne",
      "Contact"
    ];

    return Scaffold(
      backgroundColor: kPrimaryBlue, // Fond vert comme sur la maquette
      appBar: AppBar(
        title: const Text("UNIVERSITÉ"),
        backgroundColor: kPrimaryBlue,
        elevation: 0,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 20),
        itemCount: menuItems.length + 1,
        separatorBuilder: (context, index) => Divider(color: Colors.white.withOpacity(0.2), indent: 20, endIndent: 20),
        itemBuilder: (context, index) {
          // Le premier élément (Présentation) est souvent mis en avant en doré sur tes images
          if (index == menuItems.length){
            return const UTSFooter();
          }
          // Sinon, on affiche tes lignes de menu habituelles
          return ListTile(
            title: Text(
              menuItems[index],
              style: const TextStyle(
                color: Colors.white,
              ),
            ),

            onTap: () {
              if (menuItems[index] == "Contact") {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactPage()));
              } else if (menuItems[index] == "Présentation") {
                // Ton code existant pour la page Details...
              }
              // On créera la page de texte final (Historique/Présentation) juste après
              if (menuItems[index] == "Présentation") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DetailsPage(
                      title: "Présentation",
                      content: "L’université de Ouagadougou (UO) enregistre depuis l’an 2000 une arrivée massive de nouveaux bacheliers."
                          " L’accroissement rapide des effectifs a conduit à l’insuffisance et l’inadaptation des infrastructures d’accueil...", // Ton texte de l'image image_591adb.png
                    ),
                  ),
                );
              }
              // AJOUTE CE BLOC ICI
              else if (menuItems[index] == "Mot du Président") {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DetailsPage(
                      title: "Mot du Président",
                      imagePath: "assets/img.png",
                      content: "Chers étudiants, chers partenaires, l'Université Thomas SANKARA (UTS) se veut un pôle d'excellence au service du développement. Notre mission est de former des cadres compétents, intègres et engagés pour l'avenir du Burkina Faso et de l'Afrique.",
                    ),
                  ),
                );
              }
              else if (menuItems[index] == "Hymne") {
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DetailsPage(
                      title: "Hymne de l'UTS",
                      content: """
                            Couple 1:
                            Sur les chantiers de l'avenir,
                            Dressons nos fronts avec fierté,
                            Pour que l'Afrique puisse grandir,
                            Dans la science et l'intégrité.
                            
                            Refrain:
                            Université Thomas SANKARA,
                            Flambeau de savoir et d'éclat,
                            Pour la patrie, pour le combat,
                            Ton nom toujours nous guidera !
                                    """,
                    ))
                );
              }
              else if (menuItems[index] == "Contact") {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactPage()));
              }
              print("Click sur ${menuItems[index]}");
            },
          );
        },
      ),
    );
  }
}