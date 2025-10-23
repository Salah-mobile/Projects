import 'package:flutter/material.dart';
import 'package:yallalearn/modele/formation.dart';
import 'package:yallalearn/views/pages/inscrireFomation.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // for fetching data from Firestore

class CourseDesign extends StatelessWidget {
  final FormationTest formation;

  const CourseDesign({super.key, required this.formation});

  // Method to fetch formateur name from Firestore
  Future<String> _getFormateurName(String formateurId) async {
    try {
      DocumentSnapshot userDoc =
          await FirebaseFirestore.instance
              .collection(
                'User',
              ) // Assuming your users are stored under 'users' collection
              .doc(formateurId)
              .get();

      if (userDoc.exists) {
        return userDoc['UserName'] ??
            'Unknown'; // Use 'UserName' field for the formateur's name
      } else {
        return 'Unknown'; // If user not found
      }
    } catch (e) {
      print("Error fetching formateur: $e");
      return 'Unknown'; // In case of any error
    }
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("Course Description Length: ${formation.description.length}");
    debugPrint("Course Description Content: ${formation.description}");

    // Check if the image URL is valid
    String imageUrl =
        formation.imageUrl.isNotEmpty
            ? formation.imageUrl
            : 'https://via.placeholder.com/150'; // Placeholder image

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SizedBox(
        width: 250,
        height: 240,
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Inscrirefomation(formation: formation),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1E3A8A),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 13, right: 13, top: 13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      imageUrl,
                      width: 250, // Set a fixed width to avoid infinity
                      height: 100, // Set a fixed height to avoid infinity
                      fit: BoxFit.cover,
                      errorBuilder:
                          (_, __, ___) => Container(
                            color: Colors.grey[200],
                            height: 150,
                            child: const Icon(
                              Icons.broken_image,
                              color: Colors.grey,
                            ),
                          ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    formation.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Use FutureBuilder to fetch the formateur's name
                  FutureBuilder<String>(
                    future: _getFormateurName(
                      formation.formateurId,
                    ), // Fetch name by formateurId
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const CircularProgressIndicator(); // Show loading indicator
                      } else if (snapshot.hasError) {
                        return Text("Error: ${snapshot.error}"); // Handle error
                      } else if (snapshot.hasData) {
                        return Text(
                          snapshot.data!, // Display formateur's name
                          style: TextStyle(
                            color: Colors.grey[300],
                            fontSize: 14,
                          ),
                        );
                      } else {
                        return const Text(
                          'No Formateur Info', // Fallback if no data
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        );
                      }
                    },
                  ),

                  const SizedBox(height: 15),
                  Row(
                    children: [
                      const Icon(Icons.thumb_up, size: 16, color: Colors.white),
                      const SizedBox(width: 5),
                      Text(
                        "${formation.favoriteCount}",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
