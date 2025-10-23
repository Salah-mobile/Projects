import 'package:flutter/material.dart';

class CustomTextFaild extends StatelessWidget {
  final String TextHint;
  final TextEditingController myController;
  final Function(String)? onChanged; 

  const CustomTextFaild({
    required this.TextHint,
    required this.myController,
    this.onChanged, 
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: myController,
      onChanged: onChanged, 
      decoration: InputDecoration(
        hintText: TextHint,
        hintStyle: TextStyle(color: const Color.fromARGB(255, 63, 63, 63)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40),
          borderSide: BorderSide(color: Colors.blue),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40),
          borderSide: BorderSide(color: Colors.white),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40),
          borderSide: BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
