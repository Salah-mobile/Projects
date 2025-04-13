import 'package:flutter/material.dart';

class HomepageContent extends StatelessWidget {
  const HomepageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 50, right: 20, top: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Learn for free – all courses available at no cost!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            ),
            SizedBox(height: 20),
            Text(
              "With our app, you can access high-quality courses anytime, anywhere — completely free. Start learning new skills, boost your career, or explore your passions today.",
              style: TextStyle(fontSize: 15, wordSpacing: 5, height: 2),
            ),
            SizedBox(height: 20),
            Text(
              "Catégories",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
