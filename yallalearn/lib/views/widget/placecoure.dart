import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:yallalearn/modele/formation.dart';
import 'package:yallalearn/views/widget/courseDesign.dart';

class Placecoure extends StatefulWidget {
  final String categorieName; // Category name will be passed here

  const Placecoure({super.key, required this.categorieName});

  @override
  State<Placecoure> createState() => _PlacecoureState();
}

class _PlacecoureState extends State<Placecoure> {
  late Future<List<FormationTest>> _formationList;

  @override
  void didUpdateWidget(covariant Placecoure oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.categorieName != oldWidget.categorieName) {
      // If the selected category changes, reload the formations
      _formationList = getTopFormations(widget.categorieName);
    }
  }

  @override
  void initState() {
    super.initState();
    _formationList = getTopFormations(widget.categorieName);
  }

  Future<List<FormationTest>> getTopFormations(String categoryName) async {
    try {
      final querySnapshot =
          await FirebaseFirestore.instance
              .collection('Formation')
              .where(
                'categoryName',
                isEqualTo: categoryName,
              ) // Use categoryName to filter
              .limit(4)
              .get();

      return querySnapshot.docs.map((doc) {
        final data = doc.data();
        return FormationTest.fromFirestore(data);
      }).toList();
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching formations: $e");
      }
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(color: Colors.transparent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Top-rated ${widget.categorieName} courses",
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 250,
            child: FutureBuilder<List<FormationTest>>(
              future: _formationList,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("No courses available"));
                }

                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    final formation = snapshot.data![index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: CourseDesign(formation: formation),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
