import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:yallalearn/modele/formation.dart';
import 'package:yallalearn/views/pages/inscrireFomation.dart';

class Searchpage extends StatefulWidget {
  @override
  _SearchpageState createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  List<FormationTest> allFormations = [];
  List<FormationTest> filteredFormations = [];

  String searchText = '';
  bool sortByRecommended = false;

  @override
  void initState() {
    super.initState();
    fetchFormations();
  }

  Future<void> fetchFormations() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('Formation').get();
      final List<FormationTest> fetchedFormations =
          snapshot.docs
              .map((doc) => FormationTest.fromFirestore(doc.data()))
              .toList();

      setState(() {
        allFormations = fetchedFormations;
        _filterFormations();
      });
    } catch (e) {
      debugPrint('Error fetching formations: $e');
    }
  }

  void _filterFormations() {
    filteredFormations =
        allFormations.where((f) {
          return f.title.toLowerCase().contains(searchText.toLowerCase());
        }).toList();

    if (sortByRecommended) {
      filteredFormations.sort(
        (a, b) => b.favoriteCount.compareTo(a.favoriteCount),
      );
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: BackButton(color: Colors.black),
        title: const Text("Formations", style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: (val) {
                searchText = val;
                _filterFormations();
              },
              decoration: InputDecoration(
                hintText: 'Rechercher une formation',
                filled: true,
                fillColor: const Color(0xFFF6F8FC),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                FilterChip(
                  label: const Text('Plus recommandées'),
                  selected: sortByRecommended,
                  onSelected: (val) {
                    sortByRecommended = val;
                    _filterFormations();
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child:
                  filteredFormations.isEmpty
                      ? const Center(child: Text('Aucune formation trouvée'))
                      : ListView.builder(
                        itemCount: filteredFormations.length,
                        itemBuilder: (context, index) {
                          final formation = filteredFormations[index];
                          return GestureDetector(
                            onTap:
                                () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => Inscrirefomation(
                                          formation: filteredFormations[index],
                                        ),
                                  ),
                                ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF0D2B82),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              margin: const EdgeInsets.only(bottom: 12),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(8),
                                leading: ClipRRect(
                                  borderRadius: BorderRadius.circular(30),
                                  child: Image.network(
                                    formation.imageUrl,
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(
                                        Icons.error,
                                        color: Colors.red,
                                      );
                                    },
                                  ),
                                ),
                                title: Text(
                                  formation.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      formation.formateurId,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
