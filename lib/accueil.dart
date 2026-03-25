import 'package:flutter/material.dart';
// N'oublie pas d'importer tes futures pages ici
import 'formations_page.dart';
import 'universite_page.dart';
import 'campus_page.dart';
import 'recherche_page.dart';
import 'footer_widget.dart';
import 'constants.dart'; // Importe ton fichier de couleurs

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Couleurs officielles de tes maquettes
    const Color kPrimaryBlue = Color(0xFF0D47A1);
    const Color utsGold = Color(0xFFD4AF37);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 1. LE HEADER (Blanc avec Logo et Recherche)
              _buildHeader(),

              // 2. LA BARRE JAUNE (Menu de navigation)
              _buildYellowMenuBar(context, utsGold),




              const UTSFooter(),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET : HEADER ---
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Simulation du logo UTS
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text("UNIVERSITÉ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              Text("THOMAS SANKARA", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          // Icône de recherche
          const Icon(Icons.search, size: 30),
        ],
      ),
    );
  }

  // --- WIDGET : BARRE JAUNE ---
  Widget _buildYellowMenuBar(BuildContext context, Color gold) {
    return Container(
      height: 50,
      color: gold,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _menuTab(context, "UNIVERSITÉ", target: const UniversitePage()),
          _menuTab(context, "FORMATIONS", target: const FormationsPage()),
          _menuTab(context, "VIE DE CAMPUS",target: VieCampusPage()),
          _menuTab(context, "RECHERCHE",target: const RecherchePage()),
        ],
      ),
    );
  }

  Widget _menuTab(BuildContext context, String title, {Widget? target}) {
    return InkWell(
      onTap: () {
        if (target != null) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => target));
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ),
      ),
    );
  }




}