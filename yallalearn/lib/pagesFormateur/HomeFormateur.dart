import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:yallalearn/views/widget/CourseCardFormation.dart';

class Homeformateur extends StatefulWidget {
  const Homeformateur({super.key});

  @override
  State<Homeformateur> createState() => _HomeformateurState();
}

class _HomeformateurState extends State<Homeformateur> {
  String? userName;
  List<Map<String, dynamic>> formations = [];
  bool isLoading = true;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    fetchUserName();
    fetchFormations();
  }

  void fetchUserName() async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final docSnapshot =
          await FirebaseFirestore.instance.collection('User').doc(uid).get();

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        setState(() {
          userName = data?['UserName'];
        });
      }
    } catch (e) {
      setState(() {
        hasError = true;
      });
    }
  }

  Future<void> fetchFormations() async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final querySnapshot =
          await FirebaseFirestore.instance
              .collection('Formation')
              .where('formateurId', isEqualTo: uid)
              .get();

      // ترتيب البيانات محلياً وعرض فقط التي لها تفاعل
      final filteredFormations =
          querySnapshot.docs
              .map(
                (doc) => {
                  'title': doc['title'],
                  'imageUrl': doc['imageUrl'],
                  'favoriteCount': doc['favoriteCount'] ?? 0,
                },
              )
              .where((f) => f['favoriteCount'] > 0) // عرض فقط التي لها تفاعل
              .toList()
            ..sort(
              (a, b) => (b['favoriteCount'] as int).compareTo(
                a['favoriteCount'] as int,
              ),
            );

      setState(() {
        formations = filteredFormations;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        hasError = true;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 40),
              Text(
                "Welcome $userName",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "Your Best-Ranked Courses",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 30),

              if (isLoading)
                const Center(child: CircularProgressIndicator())
              else if (hasError)
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    "An error occurred while loading data.",
                    style: TextStyle(fontSize: 16, color: Colors.red),
                  ),
                )
              else if (formations.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    "You don't have any courses with interactions yet.",
                    style: TextStyle(fontSize: 16),
                  ),
                )
              else
                Column(
                  children: [
                    for (int i = 0; i < formations.length; i += 2)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 16.0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: CourseCard(
                                title: formations[i]['title'],
                                instructor: userName ?? "Instructor",
                                url: formations[i]['imageUrl'],
                                favoriteCount: formations[i]['favoriteCount'],
                              ),
                            ),
                            const SizedBox(width: 16),
                            if (i + 1 < formations.length)
                              Expanded(
                                child: CourseCard(
                                  title: formations[i + 1]['title'],
                                  instructor: userName ?? "Instructor",
                                  url: formations[i + 1]['imageUrl'],
                                  favoriteCount:
                                      formations[i + 1]['favoriteCount'],
                                ),
                              )
                            else
                              const Expanded(child: SizedBox()),
                          ],
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed("CreateFormation");
        },
        child: const Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
