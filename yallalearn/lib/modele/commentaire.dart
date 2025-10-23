import 'package:cloud_firestore/cloud_firestore.dart';

class CommentModel {
  final String id;
  final String text;
  final String auteurId;
  final DateTime date;
  final int like;
  final int dislike;
  final String userImageUrl;

  CommentModel({
    required this.id,
    required this.text,
    required this.auteurId,
    required this.date,
    required this.like,
    required this.dislike,
    required this.userImageUrl,
  });

  factory CommentModel.fromFirestore(String id, Map<String, dynamic> data) {
    return CommentModel(
      id: id,
      text: data['Text'] ?? '',
      auteurId: data['auteurId'] ?? '',
      date: (data['date'] as Timestamp).toDate(),
      like: data['Like'] ?? 0,
      dislike: data['DisLike'] ?? 0,
      userImageUrl: data['userImageUrl'] ?? '',
    );
  }
}
