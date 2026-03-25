import 'package:flutter/material.dart';
import 'footer_widget.dart';
import 'constants.dart'; // Importe ton fichier de couleurs
class DetailsPage extends StatelessWidget {
  final String title;
  final String content;
  final String? imagePath; // Le "?" signifie que l'image n'est pas obligatoire

  const DetailsPage({
    super.key,
    required this.title,
    required this.content,
    this.imagePath, // On l'ajoute ici aussi
  });

  @override
  Widget build(BuildContext context) {
    const Color kPrimaryBlue = Color(0xFF0D47A1);
    const Color utsGold = Color(0xFFD4AF37);

    return Scaffold(
      appBar: AppBar(backgroundColor: kPrimaryBlue, elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. BANDEAU VERT DU HAUT
            _buildHeader(kPrimaryBlue, utsGold),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // --- C'EST ICI QU'ON PLACE L'IMAGE ---
                  if (imagePath != null) // Si on a donné une image...
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10), // Bords arrondis
                        child: Image.asset(
                          imagePath!, // On l'affiche
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  // -------------------------------------

                  // 2. TEXTE DU CONTENU
                  Text(
                    content,
                    style: const TextStyle(fontSize: 16, height: 1.6),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),

            // 3. LE FOOTER
            const UTSFooter(),
          ],
        ),
      ),
    );
  }

  // Widget pour le bandeau vert (Titre)
  Widget _buildHeader(Color green, Color gold) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      color: green,
      child: Row(
        children: [
          Container(width: 5, height: 40, color: gold),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title.toUpperCase(),
              style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}