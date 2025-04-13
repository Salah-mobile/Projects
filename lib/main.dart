import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:yallalearn/views/pages/AcceuilPage.dart';
import 'package:yallalearn/views/pages/intro_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    @override
    // ignore: unused_element
    void initState() {
      FirebaseAuth.instance.authStateChanges().listen((User? user) {
        if (user == null) {
          print('User is currently signed out!');
        } else {
          print('User is signed in!');
        }
      });
    }
    return MaterialApp(debugShowCheckedModeBanner: false, home: IntroPage(),routes: {
      '/Acceuil':(context)=>Acceuilpage(),
    },);
  }
}
