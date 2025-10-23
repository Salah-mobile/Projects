import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:yallalearn/views/pages/favoritePage.dart';
import 'package:yallalearn/views/pages/homePage.dart';
import 'package:yallalearn/views/pages/profilePage.dart';
import 'package:yallalearn/views/pages/searchPage.dart';
import 'package:yallalearn/views/widget/bottomNavigationBar.dart';
import 'package:yallalearn/views/widget/drawer.dart';

class Acceuilpage extends StatefulWidget {
  const Acceuilpage({super.key});

  @override
  State<Acceuilpage> createState() => _AcceuilpageState();
}

class _AcceuilpageState extends State<Acceuilpage> {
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
  List<Widget> Pages = [
    HomepageContent(),
    Searchpage(),
    Favoritepage(),
    Profilepage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Color(0xFF1E3A8A)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(
                  "Student",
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
      drawer: MyDrawer(),
      body: Pages[selectedPage],
      bottomNavigationBar: MyBottomnavigationbar(
        onTabChange: (index) => onTabChange(index),
      ),
    );
  }
}
