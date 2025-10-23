//import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:yallalearn/pagesFormateur/editeProfileFormateur.dart';
import 'package:yallalearn/views/widget/InfoCardProfile.dart';

class Profileformateur extends StatefulWidget {
  const Profileformateur({super.key});

  @override
  State<Profileformateur> createState() => _ProfileformateurState();
}

class _ProfileformateurState extends State<Profileformateur> {
  String? userName;
  String? emailUser;
  String? imageUserUrl;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    fetchData();
  }

  void fetchData() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final docSnapshot =
        await FirebaseFirestore.instance.collection('User').doc(uid).get();

    if (docSnapshot.exists) {
      final data = docSnapshot.data();
      setState(() {
        emailUser = data?['email'];
        userName = data?['UserName'];
        imageUserUrl = data?['ImageUrl'];
      });
    }
  }

  Future<int> getFormationsCountForFormateur(String formateurId) async {
    final snapshot =
        await FirebaseFirestore.instance
            .collection('Formation')
            .where('formateurId', isEqualTo: formateurId)
            .get();

    return snapshot.docs.length;
  }

  Future<int> getTotalFavoriteCountForFormateur(String formateurId) async {
    final snapshot =
        await FirebaseFirestore.instance
            .collection('Formation')
            .where('formateurId', isEqualTo: formateurId)
            .get();

    int total = 0;
    for (var doc in snapshot.docs) {
      final data = doc.data();
      if (data.containsKey('favoriteCount') && data['favoriteCount'] is int) {
        total += data['favoriteCount'] as int;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(height: 8),
                IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfileformateur(),
                      ),
                    );
                  },
                ),
                Text("edit Profile"),
              ],
            ),
            SizedBox(height: 20),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle, // Makes the container circular
                image:
                    imageUserUrl != null && imageUserUrl!.isNotEmpty
                        ? DecorationImage(
                          image: NetworkImage(imageUserUrl!),
                          fit: BoxFit.cover,
                        )
                        : null,
              ),
            ),
            SizedBox(height: 10),
            Text(
              '$userName',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('$emailUser', style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FutureBuilder<int>(
                    future: getFormationsCountForFormateur(
                      FirebaseAuth.instance.currentUser!.uid,
                    ),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return InfoCard(title: 'Courses', count: 0);
                      } else if (snapshot.hasError) {
                        return InfoCard(title: 'Courses', count: 0);
                      } else {
                        return InfoCard(
                          title: 'Courses',
                          count: snapshot.data ?? 0,
                        );
                      }
                    },
                  ),
                  FutureBuilder<int>(
                    future: getTotalFavoriteCountForFormateur(
                      FirebaseAuth.instance.currentUser!.uid,
                    ),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return InfoCard(title: 'Favorites', count: 0);
                      } else if (snapshot.hasError) {
                        return InfoCard(title: 'Favorites', count: 0);
                      } else {
                        return InfoCard(
                          title: 'Favorites',
                          count: snapshot.data ?? 0,
                        );
                      }
                    },
                  ),

                  // InfoCard(title: 'Courses', count: 14),
                  //InfoCard(title: 'Favorite', count: 14),
                  // InfoCard(title: 'commentaire', count: 0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
