import 'package:flutter/material.dart';
import 'edit_profile_screen.dart'; // 👉 Import du fichier

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // 👉 Aller vers la page de modification
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const EditProfileScreen()),
              );
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          children: const [
            SizedBox(height: 20),
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/avatar.png"),
            ),
            SizedBox(height: 10),
            Text("Ayano Nana", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("MMMMMM@GMAIL.COM", style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            Text("APPLICATION LINK : YALLALEARN", style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
