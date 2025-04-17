import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'package:yallalearn/views/pages/AcceuilPage.dart';
import 'package:yallalearn/views/pages/ChoseRole.dart';
import 'package:yallalearn/views/pages/FormulairePaga.dart';
import 'package:yallalearn/views/pages/homePage.dart';
import 'package:yallalearn/views/pages/intro_page.dart'; // Import the IntroPage widget

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        authDomain: "yallalearn-65642.firebaseapp.com",
        storageBucket: "yallalearn-65642.appspot.com",
        apiKey: "AIzaSyC1-7COdYdX3FuFTbynaQ4URJfrWcLzSCg",
        appId: "1:919554762140:android:49867324d17a2d3d941459",
        messagingSenderId: "919554762140",
        projectId: "yallalearn-65642",
      ),
    );
  } catch (e) {
    print("Error initializing Firebase: $e");
  }
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        toastification.show(
          type: ToastificationType.error,
          context: context,
          title: Text("User is currently signed out!"),
          autoCloseDuration: const Duration(seconds: 5),
        );
      } else {
        toastification.show(
          type: ToastificationType.success,
          context: context,
          title: Text("User is signed in!"),
          autoCloseDuration: const Duration(seconds: 5),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IntroPage(),
      routes: {
        "SplashScren": (context) => ChoseRole(),
        "LoginUsing": (context) => Formulairepage(),
        "HomePage": (context) => HomepageContent(),
        '/Acceuil': (context) => Acceuilpage(),
      },
    );
  }
}
