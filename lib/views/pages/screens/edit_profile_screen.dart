import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';



class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final nameController = TextEditingController(text: "Ayano Nana");
  final emailController = TextEditingController(text: "MMMMMM@GMAIL.COM");
  final appLinkController = TextEditingController(text: "YALLALEARN");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Modifier le profil"),
        actions: [
          TextButton(
                  onPressed: () async {
                    // 🔥 Sauvegarder les données dans Firestore
                    await FirebaseFirestore.instance
                        .collection('users')
                        .doc('utilisateur1') // Tu peux remplacer par l’ID réel de l'utilisateur
                        .set({
                      'name': nameController.text,
                      'email': emailController.text,
                      'appLink': appLinkController.text,
                    });

                    // Revenir à la page précédente
                    Navigator.pop(context);
                  },
                  child: const Text("Valider", style: TextStyle(color: Colors.white)),
                ),

        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Nom"),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: appLinkController,
              decoration: const InputDecoration(labelText: "Lien de l'application"),
            ),
          ],
        ),
      ),
    );
  }
}
