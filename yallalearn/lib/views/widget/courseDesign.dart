import 'package:flutter/material.dart';
import 'package:yallalearn/views/pages/inscrireFomation.dart';
import 'package:yallalearn/views/widget/placecoure.dart';

class Coursedesign extends StatelessWidget {
  final FormationTest fomations;
  const Coursedesign({super.key, required this.fomations});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 330,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => Inscrirefomation(formation: fomations),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: Color(0xFF1E3A8A),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 13, right: 13, top: 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Image.asset(
                    fomations.imageUrl,
                    width: double.infinity,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  fomations.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  fomations.formateurnom,
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Icon(Icons.thumb_up, size: 16, color: Colors.white),
                    SizedBox(width: 5),
                    Text(
                      "${fomations.likes}",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
