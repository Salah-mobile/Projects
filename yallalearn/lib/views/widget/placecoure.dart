import 'package:flutter/material.dart';
import 'package:yallalearn/views/widget/courseDesign.dart';

class Placecoure extends StatefulWidget {
  final String categorie;
  const Placecoure({super.key, required this.categorie});

  @override
  State<Placecoure> createState() => _PlacecoureState();
}

class FormationTest {
  final String description;
  final String title;
  final String imageUrl;
  final String formateurnom;
  final int likes;
  final List<String> vedios;
  FormationTest(
    this.title,
    this.imageUrl,
    this.formateurnom,
    this.likes,
    this.description,
    this.vedios,
  );
}

class _PlacecoureState extends State<Placecoure> {
  List<FormationTest> fomations = [
    FormationTest(
      "Mastering Web Development: HTML, CSS, JavaScript & More",
      "assets/images/yallalearnlogo.jpg",
      "Damien Barban",
      200,
      "jdjhjrhjrhjrjr",
      ["hh", "hhh"],
    ),
    FormationTest(
      "Full-Stack Developer: From Zero to Hero",
      "assets/images/yallalearnlogo.jpg",
      "Salah Tabit",
      500,
      "jdjhjrhjrhjrjr",
      ["hh", "hhh"],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      margin: EdgeInsets.only(right: 10),
      decoration: BoxDecoration(color: Colors.transparent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Top-rated ${widget.categorie} courses",
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 340, // la hauteur de chaque carte
            child: ListView.builder(
              scrollDirection: Axis.horizontal, // scroll horizontal
              itemCount: fomations.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Coursedesign(fomations: fomations[index]),
                );
              },
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
