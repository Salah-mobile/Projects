import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:yallalearn/pagesFormateur/Formation.dart';
import 'package:yallalearn/pagesFormateur/HomeFormateur.dart';
import 'package:yallalearn/pagesFormateur/ProfileFormateur.dart';
import 'package:yallalearn/views/widget/bottomNavigationBarForfateur.dart';
import 'package:yallalearn/views/widget/drawerFormateur.dart';

class AcceuilpageFormateur extends StatefulWidget {
  const AcceuilpageFormateur({super.key});

  @override
  State<AcceuilpageFormateur> createState() => _AcceuilpageFormateurState();
}

class _AcceuilpageFormateurState extends State<AcceuilpageFormateur> {
  String? imageUserUrl;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    fetchUserName();
  }

  void fetchUserName() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final docSnapshot =
        await FirebaseFirestore.instance.collection('User').doc(uid).get();

    if (docSnapshot.exists) {
      final data = docSnapshot.data();
      setState(() {
        imageUserUrl = data?['ImageUrl'];
      });
    }
  }

  void onTabChange(value) {
    setState(() {
      selectedPage = value;
    });
  }

  var selectedPage = 0;
  List<Widget> Pages = [Homeformateur(), Formation(), Profileformateur()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Color(0xFF1E3A8A)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(
                  "Formateur",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: 8),
                CircleAvatar(backgroundImage: NetworkImage("$imageUserUrl")),
              ],
            ),
          ),
        ],
      ),
      drawer: DrawerFormateur(),
      body: Pages[selectedPage],
      bottomNavigationBar: MyBottomnavigationbarFormateur(
        onTabChange: (index) => onTabChange(index),
      ),
    );
  }
}
