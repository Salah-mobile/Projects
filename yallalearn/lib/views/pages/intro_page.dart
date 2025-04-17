import 'package:flutter/material.dart';
import 'package:yallalearn/views/pages/ChoseRole.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/yallalearnlogo.jpg"), // Make sure the image path is correct
            SizedBox(height: 50),
            MaterialButton(
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => ChoseRole()),
                  (Route<dynamic> route) =>
                      false, // This will remove all previous routes
                );
              },
              child: Text("Lets GOO", style: TextStyle(color: Colors.white)),
              color: Colors.black,
              minWidth: 200,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
