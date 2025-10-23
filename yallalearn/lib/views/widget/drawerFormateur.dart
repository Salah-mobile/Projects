import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:yallalearn/views/pages/AboutUsPage.dart';
import 'package:yallalearn/views/pages/HelpSupportPage.dart';
import 'package:yallalearn/views/pages/Settings.dart';
import 'package:yallalearn/views/pages/intro_page.dart';

class DrawerFormateur extends StatefulWidget {
  const DrawerFormateur({super.key});

  @override
  State<DrawerFormateur> createState() => _DrawerFormateurState();
}

class _DrawerFormateurState extends State<DrawerFormateur> {
  String? userName;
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
        userName = data?['UserName'];
        imageUserUrl = data?['ImageUrl'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Color(0xFF1E3A8A),
      child: SafeArea(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween, // 👈 THIS is the main column
          children: [
            // Top Section
            Column(
              children: [
                DrawerHeader(
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.network(
                          "$imageUserUrl",
                          height: 60,
                          width: 60,
                        ),
                      ),
                      SizedBox(width: 30),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "$userName",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "Formateur",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 50),
                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AboutUsPage()),
                      );
                    },
                    child: ListTile(
                      title: Text(
                        "About Us",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      leading: Icon(Icons.info, color: Colors.white),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HelpSupportPage(),
                        ),
                      );
                    },
                    child: ListTile(
                      title: Text(
                        "Help & Support",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      leading: Icon(Icons.help_outline, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SettingsPage()),
                      );
                    },
                    child: ListTile(
                      title: Text(
                        "Settings",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      leading: Icon(Icons.settings, color: Colors.grey),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: GestureDetector(
                    child: ListTile(
                      leading: const Icon(Icons.logout, color: Colors.red),
                      title: const Text(
                        "Logout",
                        style: TextStyle(color: Colors.red),
                      ),
                      onTap: () async {
                        GoogleSignIn googleSignIn = GoogleSignIn();

                        try {
                          if (await googleSignIn.isSignedIn()) {
                            await googleSignIn.disconnect();
                          }
                        } catch (e) {
                          print("GoogleSignIn disconnect error: $e");
                        }

                        await FirebaseAuth.instance.signOut();

                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const IntroPage(),
                          ),
                          (Route<dynamic> route) => false,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
