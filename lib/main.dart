import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// Application principale
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Supprime le bandeau "Debug"
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Profil Utilisateur'),
          centerTitle: true,
          backgroundColor: Colors.blueAccent,
        ),

        // Corps de la page
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Photo de profil
              const CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/profile.png'),
              ),

              const SizedBox(height: 15),

              // Nom
              const Text(
                'Mouad Goaichi',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Profession
              const Text(
                'Développeuse Flutter',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              // Carte téléphone
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                child: const ListTile(
                  leading: Icon(Icons.phone, color: Colors.blueAccent),
                  title: Text('+212 6 78 59 26 40'),
                ),
              ),

              // Carte e-mail
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                child: const ListTile(
                  leading: Icon(Icons.email, color: Colors.blueAccent),
                  title: Text('goaichimouad@gmail.com'),
                ),
              ),

              // Carte adresse
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                child: const ListTile(
                  leading: Icon(Icons.location_on, color: Colors.blueAccent),
                  title: Text('El jadida, Maroc'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
