//import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:yallalearn/pagesFormateur/editeProfileFormateur.dart';
import 'package:yallalearn/views/widget/InfoCardProfile.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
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
    print("**********************");
    print(uid);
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

  @override
  Widget build(BuildContext context) {
    print(emailUser);
    print(userName);
    print(imageUserUrl);
    print("**********************");
    return Scaffold(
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
          ],
        ),
      ),
    );
  }
}
