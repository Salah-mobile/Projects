
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class Niveau {
  String name;
  Niveau(this.name);
}

class Quiz {
  String userId;
  String formationId;
  List<Question> questions;
  int score;
  bool reussit;
  int certifId;

  Quiz(
    this.userId,
    this.formationId,
    this.questions,
    this.score,
    this.reussit,
    this.certifId,
  );
  Map<String, dynamic> toMap() {
    return {
      'UserId': userId,
      'FormationId': formationId,
      'QuestionId': questions.map((q) => q.toMap()).toList(),
      'score': score,
      'Result': reussit,
      'idCertif': certifId.toString(), // string hssab structure dyalek
    };
  }
}

class Question {
  String text;
  String correct;
  List<String> options;

  Question(this.text, this.options, this.correct);

  Map<String, dynamic> toMap() {
    return {'text': text, 'correct': correct, 'options': options};
  }

  static Question fromMap(Map<String, dynamic> map) {
    return Question(
      map['text'],
      List<String>.from(map['options']),
      map['correct'],
    );
  }
}

CollectionReference categorie = FirebaseFirestore.instance.collection(
  'categories',
);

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

