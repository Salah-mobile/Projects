import 'package:flutter/material.dart';

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Help & Support"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Help & Support"),
            SizedBox(height: 20),
            _buildParagraph(
              "At YallaLearn, we are committed to providing the best learning experience for our users. If you have any questions or face any issues while using the app, we're here to help! Below are some resources to assist you:",
            ),
            const SizedBox(height: 20),
            _buildCard(
              "Frequently Asked Questions (FAQ)",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _faqItem(
                    "How do I sign up?",
                    "Click on the 'Sign Up' button on the homepage and fill in your details.",
                  ),
                  _faqItem(
                    "How do I access the courses?",
                    "Go to the 'Courses' section and click on any course to start learning.",
                  ),
                  _faqItem(
                    "Can I track my progress?",
                    "Yes! You can track completed and in-progress courses.",
                  ),
                  _faqItem(
                    "How do I reset my password?",
                    "Click 'Forgot Password' on the login screen and follow the instructions.",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildCard(
              "Contact Us",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("• Email: yallalearn@gmail.com"),
                  Text("• Phone: +212 658896650"),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildCard(
              "Technical Support",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "• App Not Loading: Try restarting or reinstalling the app.",
                  ),
                  Text("• Video Buffering: Check your internet connection."),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildCard(
              "User Guides & Tutorials",
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("• How to enroll in a course"),
                  Text("• How to use the progress tracker"),
                  Text("• How to bookmark lessons"),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildCard(
              "Community Support",
              const Text(
                "Join our community to ask questions, share knowledge, and connect with other learners.\nVisit: community.yallalearn.com",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildParagraph(String text) {
    return Text(text, style: const TextStyle(fontSize: 16));
  }

  Widget _faqItem(String question, String answer) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "• $question",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, top: 2),
            child: Text(answer),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(String title, Widget child) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}
