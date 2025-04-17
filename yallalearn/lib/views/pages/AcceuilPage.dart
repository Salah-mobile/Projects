import 'package:flutter/material.dart';
import 'package:yallalearn/views/pages/favoritePage.dart';
import 'package:yallalearn/views/pages/homePage.dart';
import 'package:yallalearn/views/pages/profilePage.dart';
import 'package:yallalearn/views/pages/searchPage.dart';
import 'package:yallalearn/views/widget/bottomNavigationBar.dart';
import 'package:yallalearn/views/widget/drawer.dart';

class Acceuilpage extends StatefulWidget {
  const Acceuilpage({super.key});

  @override
  State<Acceuilpage> createState() => _AcceuilpageState();
}

class _AcceuilpageState extends State<Acceuilpage> {
  void onTabChange(value) {
    setState(() {
      selectedPage = value;
    });
  }

  var selectedPage = 0;
  List<Widget> Pages = [
    HomepageContent(),
    Searchpage(),
    Favoritepage(),
    Profilepage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Color(0xFF1E3A8A)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.asset("assets/images/yallalearnlogo.jpg"),
            ),
          ),
        ],
      ),
      drawer: MyDrawer(),
      body: Pages[selectedPage],
      bottomNavigationBar: MyBottomnavigationbar(
        onTabChange: (index) => onTabChange(index),
      ),
    );
  }
}
