import 'package:flutter/material.dart';
import 'package:yallalearn/modele/category.dart';
import 'package:yallalearn/views/widget/buttonPlace.dart';
import 'package:yallalearn/views/widget/placecoure.dart';

class HomepageContent extends StatefulWidget {
  const HomepageContent({super.key});

  @override
  State<HomepageContent> createState() => _HomepageContentState();
}

class _HomepageContentState extends State<HomepageContent> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      addAllDefaultCategories(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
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
            StreamBuilder<List<String>>(
              stream: getCategoriesStream(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return CircularProgressIndicator();
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Text("No categories available.");
                }

                var categories = snapshot.data!;

                return SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Buttonplace(text: categories[index]),
                      );
                    },
                  ),
                );
              },
            ),
            SizedBox(height: 20),
            Text(
              "Nos formations populaires",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
            SizedBox(height: 30),
            SizedBox(
              height: 300,
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Placecoure(categorie: "Sample Category");
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
