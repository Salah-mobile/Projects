import 'package:flutter/foundation.dart';

class FormationTest {
  final String title;
  final String imageUrl;
  final String formateurId;
  final int favoriteCount;
  final String description;
  final List<String> videoId;
  final List<String> documentsIds;
  final String categoryName; 

  FormationTest({
    required this.title,
    required this.imageUrl,
    required this.formateurId,
    required this.favoriteCount,
    required this.description,
    required this.videoId,
    required this.documentsIds,
    required this.categoryName,
  });

  factory FormationTest.fromFirestore(Map<String, dynamic> data) {
    if (kDebugMode) {
      print('Firestore fields: ${data.keys.map((k) => "'$k'").join(', ')}');
    }

    final description = data['description '] ?? data['description'];

    return FormationTest(
      title: data['title']?.toString() ?? 'No Title',
      imageUrl: data['imageUrl']?.toString() ?? '',
      formateurId: data['formateurId']?.toString() ?? 'Unknown Instructor',
      favoriteCount: (data['favoriteCount'] as int?) ?? 0,
      description: description?.toString() ?? 'No description available',
      videoId: List<String>.from(data['VideoId'] ?? []),
      documentsIds: List<String>.from(data['DocumentsIds'] ?? []),
      categoryName: data['categoryName']?.toString() ?? '',
    );
  }
}


