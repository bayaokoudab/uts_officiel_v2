import 'package:flutter/material.dart';
import 'footer_widget.dart';
import 'constants.dart';
class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  // Contrôleurs pour récupérer le texte
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  void _envoyerMessage() {
    if (_nomController.text.isEmpty || _messageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir les champs obligatoires")),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Message envoyé !"),
        content: Text("Merci ${_nomController.text}, l'UTS a bien reçu votre message."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _nomController.clear();
              _emailController.clear();
              _messageController.clear();
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color kPrimaryBlue = Color(0xFF0D47A1);
    const Color utsGold = Color(0xFFD4AF37);

    return Scaffold(
      appBar: AppBar(backgroundColor: kPrimaryBlue, elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeaderContact(kPrimaryBlue, utsGold),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("CONTACT INFO", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 30),
                  _contactItem(Icons.phone, "Téléphone", "(+226) 25 36 99 60", utsGold),
                  _contactItem(Icons.email, "Email", "contact@uts.bf", utsGold),
                  _contactItem(Icons.location_on, "Adresse", "Kadiogo, Burkina Faso", utsGold),
                  const SizedBox(height: 40),

                  const Text("ENVOYEZ NOUS UN MESSAGE", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  _buildTextField("Nom*", _nomController),
                  _buildTextField("Adresse e-mail*", _emailController),
                  _buildTextField("Message*", _messageController, isLong: true),

                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _envoyerMessage,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryBlue,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15)
                    ),
                    child: const Text("ENVOYER", style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
            const UTSFooter(),
          ],
        ),
      ),
    );
  }

  // --- LES FONCTIONS QUI MANQUAIENT ---

  Widget _buildHeaderContact(Color green, Color gold) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      color: green,
      child: Row(
        children: [
          Container(width: 5, height: 40, color: gold),
          const SizedBox(width: 15),
          const Text("CONTACT", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _contactItem(IconData icon, String title, String info, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(info),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {bool isLong = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        maxLines: isLong ? 4 : 1,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}