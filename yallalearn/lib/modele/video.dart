import 'package:cloud_firestore/cloud_firestore.dart';

class VideoModel {
  final String id;
  final String title;
  final String description;
  final String urlVideo;
  final List<String> commentaireIds;

  VideoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.urlVideo,
    required this.commentaireIds,
  });

  factory VideoModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return VideoModel(
      id: doc.id,
      title: data['title'] ?? 'No Title',
      description: data['description'] ?? '',
      urlVideo: data['UrlVideo'] ?? '',
      commentaireIds: List<String>.from(data['CommentaireId'] ?? []),
    );
  }
}
