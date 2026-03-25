import 'package:flutter/material.dart';
import 'accueil.dart';
import 'screens/accueil.dart';

void main() {
  runApp(const UTSApp());
}

class UTSApp extends StatelessWidget {
  const UTSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTS Officiel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Le vert officiel de ta maquette
        primaryColor: const Color(0xFF006633),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF006633),
          foregroundColor: Colors.white,
        ),
      ),
      home: const AccueilScreen(),
    );
  }
}