import 'package:flutter/material.dart';

class Buttonplace extends StatelessWidget {
  final String text;
  const Buttonplace({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF1E3A8A),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            text,
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
      ),
    );
  }
}
