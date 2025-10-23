import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Formation extends StatefulWidget {
  const Formation({super.key});

  @override
  State<Formation> createState() => _FormationState();
}

class _FormationState extends State<Formation> {
  List<Map<String, dynamic>> formations = [];
  List<String> niveaux = [];
  String? selectedNiveau;
  bool isLoading = true;
  Map<String, String> formateursNames = {}; // لتخزين أسماء المدربين

  @override
  void initState() {
    super.initState();
    fetchNiveaux();
    fetchFormations();
  }

  Future<void> fetchNiveaux() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('niveaux').get();

      setState(() {
        niveaux = snapshot.docs.map((doc) => doc['name'] as String).toList();
        if (niveaux.isNotEmpty) selectedNiveau = niveaux.first;
      });
    } catch (e) {
      print('Error fetching niveaux: $e');
    }
  }

  Future<String> getFormateurName(String formateurId) async {
    if (formateursNames.containsKey(formateurId)) {
      return formateursNames[formateurId]!;
    }

    try {
      final doc =
          await FirebaseFirestore.instance
              .collection('User')
              .doc(formateurId)
              .get();

      if (doc.exists) {
        final name = doc['UserName'] as String? ?? 'Formateur';
        formateursNames[formateurId] = name;
        return name;
      }
      return 'Formateur';
    } catch (e) {
      print('Error fetching formateur name: $e');
      return 'Formateur';
    }
  }

  Future<void> fetchFormations() async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      Query query = FirebaseFirestore.instance
          .collection('Formation')
          .where('formateurId', isEqualTo: uid);

      if (selectedNiveau != null && selectedNiveau != 'Tous') {
        query = query.where('niveauName', isEqualTo: selectedNiveau);
      }

      final querySnapshot = await query.get();

      // جلب أسماء جميع المدربين مرة واحدة
      final formateursIds =
          querySnapshot.docs
              .map((doc) => doc['formateurId'] as String)
              .toSet()
              .toList();

      await Future.wait(formateursIds.map((id) => getFormateurName(id)));

      setState(() {
        formations =
            querySnapshot.docs.map((doc) {
              return {
                'title': doc['title'],
                'formateurId': doc['formateurId'],
                'formateurName':
                    formateursNames[doc['formateurId']] ?? 'Formateur',
                'niveau': doc['niveauName'],
                'imageUrl':
                    doc['imageUrl'] ??
                    "https://res.cloudinary.com/dehxyyd7z/image/upload/v1745104200/pqmthjt2mxry16isndbw.png",
                'favoriteCount': doc['favoriteCount'] ?? 0,
              };
            }).toList();
        isLoading = false;
      });
    } catch (e) {
      print('Error fetching formations: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween, 
              children: [
                Text(
                  "Your courses",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  width: 200, // يمكنك تعديل القيمة حسب احتياجك
                  child: DropdownButtonFormField<String>(
                    value: selectedNiveau,
                    items:
                        ['Tous', ...niveaux].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        isLoading = true;
                      });
                      fetchFormations();
                    },
                    decoration: const InputDecoration(
                      labelText: "Filter by level",
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 10,
                      ), // تعديل المسافات الداخلية
                    ),
                    isExpanded: true, // لجعل العنصر يستخدم كل العرض المتاح
                  ),
                ),
              ],
            ),
          ),

          // قائمة الدورات
          Expanded(
            child:
                isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : formations.isEmpty
                    ? const Center(child: Text('No courses available'))
                    : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: formations.length,
                      separatorBuilder:
                          (context, index) => const Divider(height: 24),
                      itemBuilder: (context, index) {
                        final formation = formations[index];
                        return Card(
                          elevation: 2,
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                formation['imageUrl'],
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 60,
                                    height: 60,
                                    color: Colors.grey[200],
                                    child: const Icon(Icons.image),
                                  );
                                },
                              ),
                            ),
                            title: Text(
                              formation['title'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  formation['formateurName'],
                                  style: const TextStyle(color: Colors.grey),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.favorite,
                                      color: Colors.red,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${formation['favoriteCount']}',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    SizedBox(height: 6),
                                    const Icon(
                                      Icons.comment,
                                      color: Color.fromARGB(255, 62, 62, 62),
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '0',
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            trailing: SizedBox(
                              width: 80,
                              height: 40,
                              child: Chip(
                                label: Center(
                                  child: Text(
                                    formation['niveau'],
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                                backgroundColor: Colors.blue[100],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }
}
