import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Atelier 02 – Widgets de base',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Hello World!'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,   // perso
            crossAxisAlignment: CrossAxisAlignment.center,       // perso
            children: [
              // Étape 3 – Container stylisé (légèrement perso)
              Container(
                margin: const EdgeInsets.all(30),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.purpleAccent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Container personnalisé',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),

              // Étape 4 – Stack (perso: alignment topRight)
              Stack(
                alignment: Alignment.topRight,
                children: [
                  Container(width: 180, height: 180, color: Colors.green[200]),
                  const Icon(Icons.favorite, size: 90, color: Colors.red),
                  const Text(
                    'Modifié !',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              // Étape 5 – Row (perso: couleurs + spaceAround)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  Icon(Icons.home, color: Colors.orange, size: 40),
                  Icon(Icons.star, color: Colors.pink, size: 40),
                  Icon(Icons.settings, color: Colors.black54, size: 40),
                ],
              ),

              // Étape 6 – Deuxième Column (perso: textes)
              const Column(
                children: [
                  Text('Titre ajusté', style: TextStyle(fontSize: 24)),
                  SizedBox(height: 20),
                  Text('Sous-titre modifié'),
                  Icon(Icons.thumb_up, color: Colors.blue, size: 45),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
