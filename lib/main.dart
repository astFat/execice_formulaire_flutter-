import 'package:flutter/material.dart';

// Fonction principale : point d’entrée de l’application
void main() => runApp(const MyApp());

// Widget principal de l’application
// StatelessWidget car il ne contient pas d’état dynamique
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp est la racine de l’application
    return const MaterialApp(
      title: "Mon application", // Titre de l’application
      debugShowCheckedModeBanner: false, // Supprime le bandeau DEBUG
      home: MyHomePage(), // Page d’accueil
    );
  }
}

// Widget Stateful car la page contient un état (mot de passe visible ou non)
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// Classe qui gère l’état de MyHomePage
class _MyHomePageState extends State<MyHomePage> {

  // Variable pour afficher ou masquer le mot de passe
  bool _passwordVisibility = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre supérieure de l’application
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(33, 150, 243, 1), // Couleur bleue
        elevation: 9, // Ombre sous l’AppBar
        leading: const Icon(Icons.menu), // Icône à gauche
        title: const Text("Formulaire d'inscription"), // Titre
      ),

      // Corps de la page
      body: SingleChildScrollView(
        // Permet le défilement vertical
        padding: const EdgeInsets.all(16), // Marge intérieure
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // Centrage horizontal
          children: [

            // Champ de saisie : Nom & Prénom
            TextField(
              decoration: InputDecoration(
                labelText: "Nom & Prénom", // Texte du label
                hintText: "Saisir votre nom et prénom", // Texte indicatif
                prefixIcon: const Icon(Icons.person, color: Colors.blue), // Icône
                border: const OutlineInputBorder(), // Bordure
              ),
            ),

            // Espace vertical
            const SizedBox(height: 16),

            // Champ de saisie : Mot de passe
            TextField(
              obscureText: !_passwordVisibility, // Cache/affiche le mot de passe
              decoration: InputDecoration(
                labelText: "Mot de passe", // Label
                prefixIcon: const Icon(Icons.lock, color: Colors.blue), // Icône
                // Bouton pour afficher/cacher le mot de passe
                suffixIcon: IconButton(
                  onPressed: () {
                    // Met à jour l’état lors du clic
                    setState(() {
                      _passwordVisibility = !_passwordVisibility;
                    });
                  },
                  // Icône change selon l’état
                  icon: Icon(
                    _passwordVisibility
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Colors.blue,
                  ),
                ),
                border: const OutlineInputBorder(), // Bordure
              ),
            ),

            // Espace vertical
            const SizedBox(height: 16),

            // Champ de saisie : Email
            TextField(
              decoration: InputDecoration(
                labelText: "Email", // Label
                prefixIcon: const Icon(Icons.email, color: Colors.blue), // Icône
                border: const OutlineInputBorder(), // Bordure
              ),
            ),

            // Espace vertical
            const SizedBox(height: 16),

            // Champ de saisie : Message (multiligne)
            TextField(
              maxLines: 4, // Nombre de lignes
              decoration: InputDecoration(
                labelText: "Message", // Label
                prefixIcon: const Icon(Icons.message, color: Colors.blue), // Icône
                border: const OutlineInputBorder(), // Bordure
              ),
            ),

            // Espace vertical
            const SizedBox(height: 16),

            // Bouton Submit
            ElevatedButton(
              onPressed: () {
                // Action lors du clic (à compléter plus tard)
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Couleur du bouton
                minimumSize: const Size(double.infinity, 50), // Largeur maximale
              ),
              child: const Text(
                "Submit", // Texte du bouton
                style: TextStyle(color: Colors.white), // Couleur du texte
              ),
            ),
          ],
        ),
      ),
    );
  }
}
