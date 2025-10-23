import 'package:flutter/material.dart';
import 'package:yallalearn/modele/Category.dart';
import 'package:yallalearn/views/widget/buttonPlace.dart';
import 'package:yallalearn/views/widget/placecoure.dart';

class HomepageContent extends StatefulWidget {
  const HomepageContent({super.key});

  @override
  State<HomepageContent> createState() => _HomepageContentState();
}

class _HomepageContentState extends State<HomepageContent> {
  final CategoryService _categoryService = CategoryService();
  List<String> _allCategories = [];
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _loadAllCategories();
  }

  Future<void> _loadAllCategories() async {
    try {
      final categoriesStream = _categoryService.getCategoriesStream();
      final categoriesList =
          await categoriesStream.first; // take first value from the stream
      setState(() {
        _allCategories = categoriesList;
        if (_allCategories.isNotEmpty) {
          _selectedCategory = _allCategories.first;
        }
      });
    } catch (e) {
      debugPrint("Error loading categories: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Learn for free – all courses available at no cost!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            ),
            const SizedBox(height: 20),
            const Text(
              "With our app, you can access high-quality courses anytime, anywhere — completely free.",
              style: TextStyle(fontSize: 15, wordSpacing: 5, height: 2),
            ),
            const SizedBox(height: 20),
            const Text(
              "Catégories",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
            const SizedBox(height: 20),
            _allCategories.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _allCategories.length,
                    itemBuilder: (context, index) {
                      final categoryName = _allCategories[index];
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedCategory = categoryName;
                            });
                          },
                          child: Buttonplace(
                            text: categoryName,
                            isSelected: _selectedCategory == categoryName,
                          ),
                        ),
                      );
                    },
                  ),
                ),
            const SizedBox(height: 20),
            const Text(
              "Nos formations populaires",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
            const SizedBox(height: 30),
            if (_selectedCategory != null)
              SingleChildScrollView(
                child: Placecoure(
                  categorieName:
                      _selectedCategory!, // Pass the selected category name
                ),
              ),
          ],
        ),
      ),
    );
  }
}
