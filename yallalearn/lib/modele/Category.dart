import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class Category {
  String name;
  Category(this.name);
}

class CategoryService {
  CollectionReference categorie = FirebaseFirestore.instance.collection(
    'categories',
  );

  // تستعمل داخل صفحات فيها context
  Future<void> addCategory(BuildContext context, String nameCategory) async {
    try {
      await categorie.add({"name": nameCategory});
      toastification.show(
        type: ToastificationType.success,
        context: context,
        title: const Text("Category added"),
        autoCloseDuration: const Duration(seconds: 2),
      );
    } catch (e) {
      toastification.show(
        type: ToastificationType.error,
        context: context,
        title: const Text("Failed to add category"),
        autoCloseDuration: const Duration(seconds: 2),
      );
    }
  }

  // تستعمل في main بدون context
  Future<void> addAllDefaultCategories() async {
    final List<String> defaultCategories = [
      "Développement",
      "Intelligence Artificielle",
      "Cybersécurité",
      "Cloud & DevOps",
      "UI/UX & Design",
      "Données & Analyse",
      "Développement Personnel",
      "Business & Marketing",
      "Compétences Professionnelles",
      "Langues",
      "Réseaux & Systèmes",
      "Informatique Générale",
      "Mathématiques & Logique",
      "Électronique & Robotique",
      "Blockchain & Crypto",
      "Science des Données",
      "Médecine & Santé",
      "Psychologie & Développement Personnel",
      "Finance & Comptabilité",
      "Photographie & Vidéo",
      "Musique & Son",
      "Art & Créativité",
      "Culture Générale",
      "Éducation & Pédagogie",
      "Sport & Bien-être",
      "Cuisine & Nutrition",
      "Marketing Digital",
      "Gestion & Entrepreneuriat",
      "Informatique Quantique",
      "Rédaction & Copywriting",
    ];

    try {
      for (String category in defaultCategories) {
        await categorie.add({"name": category});
      }
      print("✅ Toutes les catégories ont été ajoutées");
    } catch (e) {
      print("❌ Erreur lors de l'ajout des catégories: $e");
    }
  }

  Stream<List<String>> getCategoriesStream() {
    return FirebaseFirestore.instance
        .collection('categories')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => doc['name'].toString()).toList(),
        );
  }
}
