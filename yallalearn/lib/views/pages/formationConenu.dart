import 'package:flutter/material.dart';
import 'package:yallalearn/modele/formation.dart';
import 'package:yallalearn/views/widget/curvedNaviagtionFormation.dart';
import 'package:yallalearn/views/widget/documentPlace.dart';
import 'package:yallalearn/views/widget/quizPlace.dart';
import 'package:yallalearn/views/widget/videoPlace.dart';

class Formationcontenu extends StatefulWidget {
  final FormationTest formation;

  const Formationcontenu({super.key, required this.formation});

  @override
  State<Formationcontenu> createState() => _FormationcontenuState();
}

class _FormationcontenuState extends State<Formationcontenu> {
  bool isSelected = false;
  int selectedIndex = 0;

  void favoriteClick() {
    setState(() {
      isSelected = true;
    });
  }

  void removeFavorite() {
    setState(() {
      isSelected = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      Videopalce(formation: widget.formation),
      DocumentPalce(),
      Quizplace(),
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text("Formation Contenu"),
        actions: [
          IconButton(
            onPressed: () {
              if (!isSelected) {
                favoriteClick();
              } else {
                removeFavorite();
              }
            },
            icon: Icon(
              isSelected ? Icons.favorite : Icons.favorite_border,
              color: isSelected ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: CurvedNavigationF(
        index: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
