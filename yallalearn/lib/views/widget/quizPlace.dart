import 'package:flutter/material.dart';
class Quizplace extends StatefulWidget {
  const Quizplace({super.key});

  @override
  State<Quizplace> createState() => _QuizplaceState();
}

class _QuizplaceState extends State<Quizplace> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("Quiz Place"),
    );
  }
}