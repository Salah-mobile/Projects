import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottomnavigationbar extends StatelessWidget {
  final void Function(int)? onTabChange;
  const MyBottomnavigationbar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFF1E3A8A),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: GNav(
          onTabChange: (value) => onTabChange!(value),
          duration: Duration(milliseconds: 300),
          backgroundColor: Color(0xFF1E3A8A),
          padding: EdgeInsets.all(12),
          color: Colors.white,
          activeColor: Colors.white,
          tabBackgroundColor: Color(0xFF3B82F6),
          gap: 8,
          tabs: [
            GButton(icon: Icons.home, text: "Home"),
            GButton(icon: Icons.search, text: "Search"),
            GButton(icon: Icons.favorite, text: "Favorite"),
            GButton(icon: Icons.person_rounded, text: "Profile"),
          ],
        ),
      ),
    );
  }
}
