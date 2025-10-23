import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'package:yallalearn/modele/Category.dart';
import 'package:yallalearn/pagesFormateur/AcceuilPageFormateur.dart';
import 'package:yallalearn/pagesFormateur/CreateFormation.dart';
import 'package:yallalearn/pagesFormateur/HomeFormateur.dart';
import 'package:yallalearn/pagesFormateur/LogineUsingFormateur.dart';
import 'package:yallalearn/views/pages/AcceuilPage.dart';
import 'package:yallalearn/views/pages/ChoseRole.dart';
import 'package:yallalearn/views/pages/FormulairePaga.dart';
import 'package:yallalearn/views/pages/homePage.dart';
import 'package:yallalearn/views/pages/intro_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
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
    debugPrint("Error initializing Firebase: $e");
  }

  // Initialize categories
  try {
    final categoryService = CategoryService();
    final categoriesSnapshot = await categoryService.getCategoriesStream().first;
    if (categoriesSnapshot.isEmpty) {
      await categoryService.addAllDefaultCategories();
    }
  } catch (e) {
    debugPrint("Error initializing categories: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        debugPrint("User is currently signed out!");
      } else {
        debugPrint("User is signed in!");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: _navigatorKey,
      home: const IntroPage(),
      routes: {
        "SplashScren": (context) => ChoseRole(),
        "LoginUsing": (context) => Formulairepage(),
        "HomePage": (context) => HomepageContent(),
        '/Acceuil': (context) => Acceuilpage(),
        "LogineUsingFormateur": (context) => LogineUsingFormateur(),
        "Homeformateur": (context) => Homeformateur(),
        "AcceuilFormateur": (context) => AcceuilpageFormateur(),
        "CreateFormation": (context) => CreateFormation(),
      },
      builder: (context, child) {
        return ToastificationWrapper(child: child!);
      },
    );
  }
}
