import 'package:flutter/material.dart';

class Buttonplace extends StatelessWidget {
  final String text;
  final bool isSelected;

  const Buttonplace({super.key, required this.text, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? Color(0xFF1E3A8A) : Colors.grey[300],
        borderRadius: BorderRadius.circular(50),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            text,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }
}
