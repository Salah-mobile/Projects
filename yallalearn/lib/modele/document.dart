import 'package:cloud_firestore/cloud_firestore.dart';

class DocumentModel {
  final String id;
  final String title;
  final String contenuUrl;

  DocumentModel({
    required this.id,
    required this.title,
    required this.contenuUrl,
  });

  factory DocumentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DocumentModel(
      id: doc.id,
      title: data['title'] ?? 'No Title',
      contenuUrl: data['contenu'] ?? '',
    );
  }
}
