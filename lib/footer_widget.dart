import 'package:flutter/material.dart';
import 'constants.dart';

class UTSFooter extends StatelessWidget {
  const UTSFooter({super.key});

  @override
  Widget build(BuildContext context) {
    const Color kFooterColor = Colors.black; // Noir pour le footer
    const Color lightText = Colors.white70;

    return Container(
      color: kFooterColor,
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LOGO ET CONTACTS
          _buildLogoSection(),
          const SizedBox(height: 30),

          // LIENS UTILES
          _buildFooterSection("LIENS UTILES", ["MESRSI", "CAMPUSFASO", "CAMES", "CENOU", "FONER"]),
          const SizedBox(height: 20),

          // UNIVERSITÉS PUBLIQUES
          _buildFooterSection("UNIVERSITÉS PUBLIQUES", ["UNIV. VIRTUELLE", "UNIV. JOSEPH KI-ZERBO", "UNIV. NAZI BONI"]),
          const SizedBox(height: 30),

          // CARTE (Simulation visuelle de la carte)
          const Text("LOCALISATION", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(child: Icon(Icons.map, size: 50, color: Colors.green)),
          ),

          const SizedBox(height: 20),
          const Divider(color: Colors.white24),
          const Center(
            child: Text("Copyright © 2026 Université Thomas SANKARA",
                style: TextStyle(color: Colors.white54, fontSize: 10)),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("UNIVERSITÉ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        const Text("THOMAS SANKARA", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 10),
        const Text("(+226) 25 36 99 60 / 70 44 42 94", style: TextStyle(color: Colors.white70)),
        const Text("contact@uts.bf", style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 20),

        // RANGÉE DES RÉSEAUX SOCIAUX
        Row(
          children: [
            _socialIcon(Icons.facebook),
            _socialIcon(Icons.alternate_email), // Pour simuler Twitter/X
            _socialIcon(Icons.g_mobiledata),    // Pour simuler Google+
            _socialIcon(Icons.pin_drop),        // Pour simuler Pinterest
          ],
        ),
      ],
    );
  }

  // Widget pour créer les cercles des réseaux sociaux
  Widget _socialIcon(IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white24, width: 1),
      ),
      child: Icon(icon, color: Colors.white70, size: 18),
    );
  }

  Widget _buildFooterSection(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 10),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Text(item, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        )).toList(),
      ],
    );
  }
}