import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About Us"), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _buildCard(
              context,
              title: "Welcome to YallaLearn",
              content:
                  "A platform where learning is accessible, free, and designed to empower you on your educational journey. Our team is dedicated to providing high-quality courses that you can access anytime, anywhere, all for free. Whether you're looking to enhance your skills or dive into new areas of knowledge, we’re here to support your learning goals.",
            ),
            SizedBox(height: 16),
            _buildCard(
              context,
              title: "Our Story",
              content:
                  "The idea behind YallaLearn came from the desire to make education accessible to everyone. We believe that learning should be free and available to all, regardless of background or location. With our platform, we aim to bridge the gap by offering a wide range of online courses, from basic skills to advanced topics, so you can learn and grow at your own pace.",
            ),
            SizedBox(height: 16),
            _buildCard(
              context,
              title: "Meet the Team",
              content: """
- SALAH EDDINE TABIT
- RGUIGUE NAJWA 
- REKHADDA MOHAMED 
- CHRAFA SOUBI 
- KHAOULA LATER
""",
            ),
            SizedBox(height: 16),
            _buildCard(
              context,
              title: "Our Mission",
              content:
                  "We are committed to providing a solid foundation for learners to access quality courses at no cost. Through innovation and collaboration, we aspire to create a global community of learners who share a passion for growth and development.",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(content, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
