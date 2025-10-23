import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';


class CurvedNavigationF extends StatelessWidget {
  final Function(int)? onTap;
  final int index;
  const CurvedNavigationF({
    super.key,
    this.onTap,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return CurvedNavigationBar(
      index: index,
      animationDuration: Duration(milliseconds: 300),
      backgroundColor: Colors.white,
      color: Color(0xFF1E3A8A),
      onTap: onTap,
      items: [
        Icon(Icons.slow_motion_video_sharp, color: Colors.white, size: 30),
        Icon(Icons.document_scanner, color: Colors.white, size: 30),
        Icon(Icons.question_mark, color: Colors.white, size: 30),
      ],
    );
  }
}
