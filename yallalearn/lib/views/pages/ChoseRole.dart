import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:yallalearn/pagesFormateur/LogineUsingFormateur.dart';
import 'package:yallalearn/views/pages/FormulairePaga.dart';

class ChoseRole extends StatelessWidget {
  const ChoseRole({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 300,
              child: Lottie.asset("assets/lotties/lot1.json"),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
            ),
            SizedBox(height: 60),
            Center(
              child: Text(
                "WELCOM TO YallaLearn",
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(height: 60),

            Center(
              child: MaterialButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LogineUsingFormateur(),
                    ),
                  );
                },
                child: Text(
                  "Teacher",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                color: Colors.white,
                minWidth: 250,
                height: 50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                  side: BorderSide(
                    color: Colors.blue, // Change this to any color you like
                    width: 3, // Adjust the width of the border
                  ),
                ),
              ),
            ),
            SizedBox(height: 30),
            Center(
              child: MaterialButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Formulairepage()),
                  );
                },
                child: Text(
                  "Student",
                  style: TextStyle(
                    color: Colors.green[300],
                    fontWeight: FontWeight.w700,
                  ),
                ),
                color: Colors.white,
                minWidth: 250,
                height: 50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                  side: BorderSide(color: Colors.green.shade300, width: 3),
                ),
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
