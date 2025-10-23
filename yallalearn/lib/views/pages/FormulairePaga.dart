import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:toastification/toastification.dart';
import 'package:yallalearn/views/pages/AcceuilPage.dart';
import 'package:yallalearn/views/pages/homePage.dart';

class Formulairepage extends StatefulWidget {
  const Formulairepage({super.key});

  @override
  State<Formulairepage> createState() => _FormulairepageState();
}

class _FormulairepageState extends State<Formulairepage> {
  TextEditingController emailLogin = TextEditingController();
  TextEditingController emailUsing = TextEditingController();
  TextEditingController passwordLogin = TextEditingController();
  TextEditingController passwordUsing = TextEditingController();
  TextEditingController passwordUsinConfirm = TextEditingController();
  TextEditingController UserName = TextEditingController();

  CollectionReference users = FirebaseFirestore.instance.collection('User');
  final user = FirebaseAuth.instance.currentUser;

  Future<void> addUser() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print("User is not logged in");
        return;
      }
      final uid = user.uid;

      if (uid == null) {
        toastification.show(
          type: ToastificationType.error,
          context: context,
          title: Text("No user signed in."),
          autoCloseDuration: const Duration(seconds: 5),
        );
        return;
      }

      await users.doc(uid).set({
        'idUser': uid, // 👈 هنا زدناها
        'UserName': UserName.text,
        'email': emailUsing.text,
        'password': passwordUsing.text,
        'Role': 'Student',
        'ImageUrl':
            'https://res.cloudinary.com/dehxyyd7z/image/upload/v1745103940/avo5mxe3vsa9xsjodmaq.png',
      });

      toastification.show(
        type: ToastificationType.success,
        context: context,
        title: const Text("Formateur Added"),
        autoCloseDuration: const Duration(seconds: 5),
      );
    } catch (e) {
      toastification.show(
        type: ToastificationType.error,
        context: context,
        title: Text("Failed to add Formateur: $e"),
        autoCloseDuration: const Duration(seconds: 5),
      );
    }
  }

  // signin width google
  Future signInWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn(
        clientId:
            "919554762140-4v6gkh76cf8e7pbenu4mmfko47klk3h8.apps.googleusercontent.com",
      );
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        toastification.show(
          type: ToastificationType.error,
          context: context,
          title: Text('تم إلغاء تسجيل الدخول من قبل المستخدم'),
          autoCloseDuration: const Duration(seconds: 5),
        );
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // تسجيل الدخول في Firebase
      await FirebaseAuth.instance.signInWithCredential(credential);

      // جلب بيانات المستخدم
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        CollectionReference users = FirebaseFirestore.instance.collection(
          'User',
        );

        final existingUser = await users.doc(user.uid).get();

        if (!existingUser.exists) {
          await users.doc(user.uid).set({
            "description": "add avec google",
            'UserName': user.displayName ?? '',
            'email': user.email ?? '',
            'ImageUrl':
                "https://res.cloudinary.com/dehxyyd7z/image/upload/v1745103940/avo5mxe3vsa9xsjodmaq.png",
            "Role": "Student",
          });
        }
      }

      // توجيه المستخدم للصفحة الرئيسية
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil("AcceuilFormateur", (route) => false);
    } catch (error) {
      toastification.show(
        type: ToastificationType.error,
        context: context,
        title: Text("حدث خطأ أثناء تسجيل الدخول باستخدام Google: $error"),
        autoCloseDuration: const Duration(seconds: 5),
      );
    }
  }

  // signin with facebook
  Future<void> signInWithFacebook() async {
    try {
      final LoginResult loginResult = await FacebookAuth.instance.login();

      if (loginResult.status == LoginStatus.success) {
        final OAuthCredential facebookAuthCredential =
            FacebookAuthProvider.credential(loginResult.accessToken!.token);

        await FirebaseAuth.instance.signInWithCredential(
          facebookAuthCredential,
        );

        // 🟢 جلب معلومات المستخدم
        User? user = FirebaseAuth.instance.currentUser;

        if (user != null) {
          CollectionReference users = FirebaseFirestore.instance.collection(
            'User',
          );

          final existingUser = await users.doc(user.uid).get();

          if (!existingUser.exists) {
            await users.doc(user.uid).set({
              "Role": "Formateur",
              "description": "add avec google",
              'UserName': user.displayName ?? '',
              'email': user.email ?? 'nulle',
              // 'ImageUrl': user.photoURL ?? 'men ba3ed',
              'ImageUrl':
                  "https://res.cloudinary.com/dehxyyd7z/image/upload/v1745103940/avo5mxe3vsa9xsjodmaq.png",
            });
          }
        }

        //  التوجيه للصفحة الرئيسية
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil("AcceuilFormateur", (route) => false);
      } else {
        toastification.show(
          type: ToastificationType.error,
          context: context,
          title: const Text("تم إلغاء تسجيل الدخول أو فشلت العملية"),
          autoCloseDuration: const Duration(seconds: 5),
        );
      }
    } catch (error) {
      toastification.show(
        type: ToastificationType.error,
        context: context,
        title: Text("حدث خطأ أثناء تسجيل الدخول: $error"),
        autoCloseDuration: const Duration(seconds: 5),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Center(
            child: Image.asset("assets/images/yallalearnlogo.jpg", height: 230),
          ),
          Container(
            decoration: BoxDecoration(
              color: Color(0xFF172441),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(35),
                topRight: Radius.circular(35),
              ),
              boxShadow: [
                BoxShadow(
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(0.4),
                  spreadRadius: 5,
                  blurRadius: 9,
                ),
              ],
            ),
            child: DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  TabBar(
                    labelColor: Colors.blue,
                    unselectedLabelColor: Colors.white,
                    labelStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5, // Style for the selected label
                    ),
                    unselectedLabelStyle: TextStyle(
                      fontSize: 16,
                      fontWeight:
                          FontWeight.normal, // Style for the unselected label
                    ),
                    isScrollable: false,
                    indicator: BoxDecoration(), // Remove the default indicator
                    tabs: [Tab(text: "Login"), Tab(text: "Signup")],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFF1E3A8A),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(50),
                        topRight: Radius.circular(50),
                      ),
                    ),
                    height: 400, // Height of TabBarView
                    child: TabBarView(
                      children: [
                        SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(30.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 10),
                                Text(
                                  "Email",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 10),

                                TextField(
                                  controller: emailLogin,
                                  decoration: InputDecoration(
                                    hintText: "xxxxxx.@gmail.com",
                                    hintStyle: TextStyle(color: Colors.grey),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.blue,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(color: Colors.red),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 30),
                                Text(
                                  "Password",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 10),
                                TextField(
                                  controller: passwordLogin,
                                  decoration: InputDecoration(
                                    hintText: "Write your password",
                                    hintStyle: TextStyle(color: Colors.grey),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.blue,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(color: Colors.red),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () async {
                                        if (emailLogin.text == "") {
                                          toastification.show(
                                            context:
                                                context, // optional if you use ToastificationWrapper
                                            title: Text('please entrer email.'),
                                            autoCloseDuration: const Duration(
                                              seconds: 5,
                                            ),
                                          );
                                          return;
                                        } else {
                                          try {
                                            await FirebaseAuth.instance
                                                .sendPasswordResetEmail(
                                                  email: emailLogin.text,
                                                );

                                            toastification.show(
                                              context:
                                                  context, // optional if you use ToastificationWrapper
                                              title: Text(
                                                'arsalna lyan en email.',
                                              ),
                                              autoCloseDuration: const Duration(
                                                seconds: 7,
                                              ),
                                            );
                                          } catch (e) {
                                            toastification.show(
                                              context:
                                                  context, // optional if you use ToastificationWrapper
                                              title: Text('email not fond'),
                                              autoCloseDuration: const Duration(
                                                seconds: 7,
                                              ),
                                            );
                                          }
                                        }
                                      },
                                      child: Text(
                                        "Forget password ?",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w300,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                Center(
                                  child: MaterialButton(
                                    height: 40,
                                    onPressed: () async {
                                      if (emailLogin.text.isNotEmpty ||
                                          passwordLogin.text.isNotEmpty) {
                                        try {
                                          final credential = await FirebaseAuth
                                              .instance
                                              .signInWithEmailAndPassword(
                                                email: emailLogin.text,
                                                password: passwordLogin.text,
                                              );
                                          if (credential.user!.emailVerified) {
                                            Navigator.of(
                                              context,
                                            ).pushReplacement(
                                              MaterialPageRoute(
                                                builder:
                                                    (context) =>
                                                        Acceuilpage(),
                                              ),
                                            );
                                          } else {
                                            FirebaseAuth.instance.currentUser!
                                                .sendEmailVerification();
                                            toastification.show(
                                              type: ToastificationType.error,

                                              context:
                                                  context, // optional if you use ToastificationWrapper
                                              title: Text(
                                                'please verifier email',
                                              ),
                                              autoCloseDuration: const Duration(
                                                seconds: 5,
                                              ),
                                            );
                                          }
                                        } on FirebaseAuthException catch (e) {
                                          if (e.code == 'user-not-found') {
                                            toastification.show(
                                              type: ToastificationType.error,

                                              context:
                                                  context, // optional if you use ToastificationWrapper
                                              title: Text(
                                                'No user found for that email.',
                                              ),
                                              autoCloseDuration: const Duration(
                                                seconds: 5,
                                              ),
                                            );
                                          } else if (e.code ==
                                              'wrong-password') {
                                            toastification.show(
                                              type: ToastificationType.error,

                                              context:
                                                  context, // optional if you use ToastificationWrapper
                                              title: Text(
                                                'Wrong password provided for that user.',
                                              ),
                                              autoCloseDuration: const Duration(
                                                seconds: 5,
                                              ),
                                            );
                                          }
                                        }
                                      } else {
                                        toastification.show(
                                          context:
                                              context, // optional if you use ToastificationWrapper
                                          title: Text("entrer tout les champ"),
                                          autoCloseDuration: const Duration(
                                            seconds: 5,
                                          ),
                                        );
                                      }
                                    },
                                    minWidth: 200,
                                    child: Text(
                                      "Login",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18,
                                      ),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 7),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    IconButton(
                                      icon: Icon(
                                        Icons.facebook,
                                        size: 30,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        //facebook
                                        signInWithFacebook();
                                      },
                                    ),
                                    IconButton(
                                      icon: FaIcon(
                                        FontAwesomeIcons.google,
                                        color: Colors.white,
                                      ), // Google icon from FontAwesome
                                      onPressed: () {
                                        signInWithGoogle();
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(30.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 10),
                                Text(
                                  "UserName",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 10),
                                TextField(
                                  controller: UserName,
                                  decoration: InputDecoration(
                                    hintText: "Write your user name",
                                    hintStyle: TextStyle(color: Colors.grey),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.blue,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(color: Colors.red),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "Email",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 10),
                                TextField(
                                  controller: emailUsing,
                                  decoration: InputDecoration(
                                    hintText: "xxxx@gmail.com",
                                    hintStyle: TextStyle(color: Colors.grey),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.blue,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(color: Colors.red),
                                    ),
                                  ),
                                ),

                                SizedBox(height: 10),
                                Text(
                                  "Password",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 10),
                                TextField(
                                  controller: passwordUsing,
                                  decoration: InputDecoration(
                                    hintText: "Write your password",
                                    hintStyle: TextStyle(color: Colors.grey),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.blue,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(color: Colors.red),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "Confirm your password",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 10),
                                TextField(
                                  controller: passwordUsinConfirm,
                                  decoration: InputDecoration(
                                    hintText: "Confirm your password",
                                    hintStyle: TextStyle(color: Colors.grey),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.blue,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(
                                        color: Colors.white,
                                      ),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(40),
                                      borderSide: BorderSide(color: Colors.red),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 30),
                                Center(
                                  child: MaterialButton(
                                    height: 40,
                                    onPressed: () async {
                                      if (passwordUsing.text !=
                                          passwordUsinConfirm.text) {
                                        toastification.show(
                                          type: ToastificationType.error,
                                          context: context,
                                          title: Text(
                                            "The password no confirme.",
                                          ),
                                          autoCloseDuration: Duration(
                                            seconds: 5,
                                          ),
                                        );
                                        return;
                                      }

                                      if (emailUsing.text.isNotEmpty &&
                                          UserName.text.isNotEmpty &&
                                          passwordUsing.text.isNotEmpty &&
                                          passwordUsinConfirm.text.isNotEmpty) {
                                        try {
                                          final credential = await FirebaseAuth
                                              .instance
                                              .createUserWithEmailAndPassword(
                                                email: emailUsing.text,
                                                password: passwordUsing.text,
                                              );

                                          // إرسال إيميل التحقق
                                          FirebaseAuth.instance.currentUser!
                                              .sendEmailVerification();
                                          addUser();

                                          // التنقل للصفحة الموالية
                                          Navigator.of(context).pushReplacement(
                                            MaterialPageRoute(
                                              builder:
                                                  (context) => Formulairepage(),
                                            ),
                                          );
                                          toastification.show(
                                            type: ToastificationType.error,
                                            context: context,
                                            title: Text(
                                              "Plese verifier Email and sajel dokhole.",
                                            ),
                                            autoCloseDuration: Duration(
                                              seconds: 5,
                                            ),
                                          );
                                        } on FirebaseAuthException catch (e) {
                                          // التعامل مع الأخطاء ديال Firebase Auth
                                          if (e.code == 'weak-password') {
                                            toastification.show(
                                              type: ToastificationType.error,
                                              context: context,
                                              title: Text(
                                                "The password provided is too weak.",
                                              ),
                                              autoCloseDuration: Duration(
                                                seconds: 5,
                                              ),
                                            );
                                          } else if (e.code ==
                                              'email-already-in-use') {
                                            toastification.show(
                                              type: ToastificationType.error,
                                              context: context,
                                              title: Text(
                                                "The account already exists for that email.",
                                              ),
                                              autoCloseDuration: Duration(
                                                seconds: 5,
                                              ),
                                            );
                                          }
                                        } catch (e) {
                                          toastification.show(
                                            type: ToastificationType.error,
                                            context: context,
                                            title: Text("$e"),
                                            autoCloseDuration: Duration(
                                              seconds: 5,
                                            ),
                                          );
                                        }
                                      } else {
                                        toastification.show(
                                          type: ToastificationType.error,
                                          context: context,
                                          title: Text("entrer tout les champ"),
                                          autoCloseDuration: Duration(
                                            seconds: 5,
                                          ),
                                        );
                                      }
                                    },

                                    minWidth: 200,
                                    child: Text(
                                      "Sign up",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18,
                                      ),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:toastification/toastification.dart';
// import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
// import 'package:yallalearn/views/pages/AcceuilPage.dart';

// class Formulairepage extends StatefulWidget {
//   const Formulairepage({super.key});

//   @override
//   State<Formulairepage> createState() => _FormulairepageState();
// }

// class _FormulairepageState extends State<Formulairepage> {
//   TextEditingController emailLogin = TextEditingController();
//   TextEditingController emailUsing = TextEditingController();
//   TextEditingController passwordLogin = TextEditingController();
//   TextEditingController passwordUsing = TextEditingController();
//   TextEditingController passwordUsinConfirm = TextEditingController();
//   TextEditingController UserName = TextEditingController();
//   CollectionReference users = FirebaseFirestore.instance.collection('User');
//   final user = FirebaseAuth.instance.currentUser;
//   Future<void> addUser() async {
//     try {
//       final user = FirebaseAuth.instance.currentUser;
//       if (user == null) {
//         print("User is not logged in");
//         return;
//       }
//       final uid = user.uid;

//       if (uid == null) {
//         toastification.show(
//           type: ToastificationType.error,
//           context: context,
//           title: Text("No user signed in."),
//           autoCloseDuration: const Duration(seconds: 5),
//         );
//         return;
//       }

//       await users.doc(uid).set({
//         'idUser': uid, // 👈 هنا زدناها
//         'UserName': UserName.text,
//         'email': emailUsing.text,
//         'password': passwordUsing.text,
//         'Role': 'Student',
//         'ImageUrl':
//             'https://res.cloudinary.com/dehxyyd7z/image/upload/v1745103940/avo5mxe3vsa9xsjodmaq.png',
//       });

//       toastification.show(
//         type: ToastificationType.success,
//         context: context,
//         title: const Text("Formateur Added"),
//         autoCloseDuration: const Duration(seconds: 5),
//       );
//     } catch (e) {
//       toastification.show(
//         type: ToastificationType.error,
//         context: context,
//         title: Text("Failed to add Formateur: $e"),
//         autoCloseDuration: const Duration(seconds: 5),
//       );
//     }
//   }

//   // signin width google
//   Future signInWithGoogle() async {
//     try {
//       // بدء عملية تسجيل الدخول باستخدام Google
//       final GoogleSignIn googleSignIn = GoogleSignIn(
//         clientId:
//             "919554762140-4v6gkh76cf8e7pbenu4mmfko47klk3h8.apps.googleusercontent.com",
//       );
//       final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

//       if (googleUser == null) {
//         toastification.show(
//           type: ToastificationType.error,
//           context: context, // optional if you use ToastificationWrapper
//           title: Text('تم إلغاء تسجيل الدخول من قبل المستخدم'),
//           autoCloseDuration: const Duration(seconds: 5),
//         );
//         return;
//       }

//       // الحصول على تفاصيل المصادقة من الطلب
//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;

//       // إنشاء بيانات الاعتماد
//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       // تسجيل الدخول باستخدام بيانات الاعتماد
//       await FirebaseAuth.instance.signInWithCredential(credential);

//       // التوجيه إلى صفحة "الصفحة الرئيسية" بعد تسجيل الدخول
//       Navigator.of(
//         context,
//       ).pushNamedAndRemoveUntil("HomePage", (route) => false);
//     } catch (error) {
//       toastification.show(
//         type: ToastificationType.error,

//         context: context, // optional if you use ToastificationWrapper
//         title: Text("حدث خطأ أثناء تسجيل الدخول باستخدام Google: $error"),
//         autoCloseDuration: const Duration(seconds: 5),
//       );
//     }
//   }

//   // signin with facebook
//   Future<void> signInWithFacebook() async {
//     try {
//       final LoginResult loginResult = await FacebookAuth.instance.login();

//       if (loginResult.status == LoginStatus.success) {
//         // إذا تم تسجيل الدخول بنجاح، اعرض بيانات الحسابات المتاحة
//         final OAuthCredential facebookAuthCredential =
//             FacebookAuthProvider.credential(loginResult.accessToken!.token);

//         await FirebaseAuth.instance.signInWithCredential(
//           facebookAuthCredential,
//         );
//         Navigator.of(
//           context,
//         ).pushNamedAndRemoveUntil("HomePage", (route) => false);
//       } else {
//         toastification.show(
//           type: ToastificationType.error,

//           context: context,
//           title: const Text("تم إلغاء تسجيل الدخول أو فشلت العملية"),
//           autoCloseDuration: const Duration(seconds: 5),
//         );
//       }
//     } catch (error) {
//       toastification.show(
//         type: ToastificationType.error,

//         context: context,
//         title: Text("حدث خطأ أثناء تسجيل الدخول: $error"),
//         autoCloseDuration: const Duration(seconds: 5),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Center(
//               child: Image.asset(
//                 "assets/images/yallalearnlogo.jpg",
//                 height: 230,
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 color: Color(0xFF172441),
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(35),
//                   topRight: Radius.circular(35),
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.4),
//                     spreadRadius: 5,
//                     blurRadius: 9,
//                   ),
//                 ],
//               ),
//               child: DefaultTabController(
//                 length: 2,
//                 child: Column(
//                   children: [
//                     TabBar(
//                       labelColor: Colors.blue,
//                       unselectedLabelColor: Colors.white,
//                       labelStyle: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         letterSpacing: 1.5, // Style for the selected label
//                       ),
//                       unselectedLabelStyle: TextStyle(
//                         fontSize: 16,
//                         fontWeight:
//                             FontWeight.normal, // Style for the unselected label
//                       ),
//                       isScrollable: false,
//                       indicator:
//                           BoxDecoration(), // Remove the default indicator
//                       tabs: [Tab(text: "Login"), Tab(text: "Signup")],
//                     ),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Color(0xFF1E3A8A),
//                         borderRadius: BorderRadius.only(
//                           topLeft: Radius.circular(50),
//                           topRight: Radius.circular(50),
//                         ),
//                       ),
//                       height: 400, // Height of TabBarView
//                       child: TabBarView(
//                         children: [
//                           SingleChildScrollView(
//                             child: Padding(
//                               padding: const EdgeInsets.all(30.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   SizedBox(height: 10),
//                                   Text(
//                                     "Email",
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.w500,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                   SizedBox(height: 10),
//                                   TextField(
//                                     controller: emailLogin,
//                                     decoration: InputDecoration(
//                                       hintText: "xxxxxx.@gmail.com",
//                                       hintStyle: TextStyle(color: Colors.grey),
//                                       enabledBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.blue,
//                                         ),
//                                       ),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                       errorBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.red,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(height: 30),
//                                   Text(
//                                     "Password",
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.w500,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                   SizedBox(height: 10),
//                                   TextField(
//                                     controller: passwordLogin,
//                                     decoration: InputDecoration(
//                                       hintText: "Write your password",
//                                       hintStyle: TextStyle(color: Colors.grey),
//                                       enabledBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.blue,
//                                         ),
//                                       ),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                       errorBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.red,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(height: 10),

//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.end,
//                                     children: [
//                                       GestureDetector(
//                                         onTap: () async {
//                                           if (emailLogin.text == "") {
//                                             toastification.show(
//                                               context:
//                                                   context, // optional if you use ToastificationWrapper
//                                               title: Text(
//                                                 'please entrer email.',
//                                               ),
//                                               autoCloseDuration: const Duration(
//                                                 seconds: 5,
//                                               ),
//                                             );
//                                             return;
//                                           } else {
//                                             try {
//                                               await FirebaseAuth.instance
//                                                   .sendPasswordResetEmail(
//                                                     email: emailLogin.text,
//                                                   );

//                                               toastification.show(
//                                                 context:
//                                                     context, // optional if you use ToastificationWrapper
//                                                 title: Text(
//                                                   'arsalna lyan en email.',
//                                                 ),
//                                                 autoCloseDuration:
//                                                     const Duration(seconds: 7),
//                                               );
//                                             } catch (e) {
//                                               toastification.show(
//                                                 context:
//                                                     context, // optional if you use ToastificationWrapper
//                                                 title: Text('email not fond'),
//                                                 autoCloseDuration:
//                                                     const Duration(seconds: 7),
//                                               );
//                                             }
//                                           }
//                                         },
//                                         child: Text(
//                                           "Forget password ?",
//                                           style: TextStyle(
//                                             color: Colors.white,
//                                             fontWeight: FontWeight.w300,
//                                             fontSize: 16,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(height: 20),
//                                   Center(
//                                     child: MaterialButton(
//                                       height: 40,
//                                       onPressed: () async {
//                                         if (emailLogin.text.isNotEmpty ||
//                                             passwordLogin.text.isNotEmpty) {
//                                           try {
//                                             final credential =
//                                                 await FirebaseAuth.instance
//                                                     .signInWithEmailAndPassword(
//                                                       email: emailLogin.text,
//                                                       password:
//                                                           passwordLogin.text,
//                                                     );
//                                             if (credential
//                                                 .user!
//                                                 .emailVerified) {
//                                               addUser();
//                                               Navigator.of(
//                                                 context,
//                                               ).pushReplacement(
//                                                 MaterialPageRoute(
//                                                   builder:
//                                                       (context) =>
//                                                           Acceuilpage(),
//                                                 ),
//                                               );
//                                             } else {
//                                               FirebaseAuth.instance.currentUser!
//                                                   .sendEmailVerification();
//                                               toastification.show(
//                                                 type: ToastificationType.error,

//                                                 context:
//                                                     context, // optional if you use ToastificationWrapper
//                                                 title: Text(
//                                                   'please verifier email',
//                                                 ),
//                                                 autoCloseDuration:
//                                                     const Duration(seconds: 5),
//                                               );
//                                             }
//                                           } on FirebaseAuthException catch (e) {
//                                             if (e.code == 'user-not-found') {
//                                               toastification.show(
//                                                 type: ToastificationType.error,

//                                                 context:
//                                                     context, // optional if you use ToastificationWrapper
//                                                 title: Text(
//                                                   'No user found for that email.',
//                                                 ),
//                                                 autoCloseDuration:
//                                                     const Duration(seconds: 5),
//                                               );
//                                             } else if (e.code ==
//                                                 'wrong-password') {
//                                               toastification.show(
//                                                 type: ToastificationType.error,

//                                                 context:
//                                                     context, // optional if you use ToastificationWrapper
//                                                 title: Text(
//                                                   'Wrong password provided for that user.',
//                                                 ),
//                                                 autoCloseDuration:
//                                                     const Duration(seconds: 5),
//                                               );
//                                             }
//                                           }
//                                         } else {
//                                           toastification.show(
//                                             context:
//                                                 context, // optional if you use ToastificationWrapper
//                                             title: Text(
//                                               "entrer tout les champ",
//                                             ),
//                                             autoCloseDuration: const Duration(
//                                               seconds: 5,
//                                             ),
//                                           );
//                                         }
//                                       },
//                                       minWidth: 200,
//                                       child: Text(
//                                         "Login",
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: 18,
//                                         ),
//                                       ),
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(6),
//                                       ),
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                   SizedBox(height: 7),
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       IconButton(
//                                         icon: Icon(
//                                           Icons.facebook,
//                                           size: 30,
//                                           color: Colors.white,
//                                         ),
//                                         onPressed: () {
//                                           //facebook
//                                           signInWithFacebook();
//                                         },
//                                       ),
//                                       IconButton(
//                                         icon: FaIcon(
//                                           FontAwesomeIcons.google,
//                                           color: Colors.white,
//                                         ), // Google icon from FontAwesome
//                                         onPressed: () {
//                                           signInWithGoogle();
//                                         },
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           SingleChildScrollView(
//                             child: Padding(
//                               padding: const EdgeInsets.all(30.0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   SizedBox(height: 10),
//                                   Text(
//                                     "UserName",
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.w500,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                   SizedBox(height: 10),
//                                   TextField(
//                                     controller: UserName,
//                                     decoration: InputDecoration(
//                                       hintText: "Write your user name",
//                                       hintStyle: TextStyle(color: Colors.grey),
//                                       enabledBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.blue,
//                                         ),
//                                       ),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                       errorBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.red,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(height: 10),
//                                   Text(
//                                     "Email",
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.w500,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                   SizedBox(height: 10),
//                                   TextField(
//                                     controller: emailUsing,
//                                     decoration: InputDecoration(
//                                       hintText: "xxxx@gmail.com",
//                                       hintStyle: TextStyle(color: Colors.grey),
//                                       enabledBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.blue,
//                                         ),
//                                       ),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                       errorBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.red,
//                                         ),
//                                       ),
//                                     ),
//                                   ),

//                                   SizedBox(height: 10),
//                                   Text(
//                                     "Password",
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.w500,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                   SizedBox(height: 10),
//                                   TextField(
//                                     controller: passwordUsing,
//                                     decoration: InputDecoration(
//                                       hintText: "Write your password",
//                                       hintStyle: TextStyle(color: Colors.grey),
//                                       enabledBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.blue,
//                                         ),
//                                       ),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                       errorBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.red,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(height: 10),
//                                   Text(
//                                     "Confirm your password",
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.w500,
//                                       fontSize: 16,
//                                     ),
//                                   ),
//                                   SizedBox(height: 10),
//                                   TextField(
//                                     controller: passwordUsinConfirm,
//                                     decoration: InputDecoration(
//                                       hintText: "Confirm your password",
//                                       hintStyle: TextStyle(color: Colors.grey),
//                                       enabledBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.blue,
//                                         ),
//                                       ),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                       errorBorder: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(40),
//                                         borderSide: BorderSide(
//                                           color: Colors.red,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(height: 30),
//                                   Center(
//                                     child: MaterialButton(
//                                       height: 40,
//                                       onPressed: () async {
//                                         if (passwordUsing.text !=
//                                             passwordUsinConfirm.text) {
//                                           toastification.show(
//                                             type: ToastificationType.error,

//                                             context:
//                                                 context, // optional if you use ToastificationWrapper
//                                             title: Text(
//                                               "The password no confirme.",
//                                             ),
//                                             autoCloseDuration: const Duration(
//                                               seconds: 5,
//                                             ),
//                                           );
//                                         }
//                                         if (emailUsing.text.isNotEmpty &&
//                                             UserName.text.isNotEmpty &&
//                                             passwordUsing.text.isNotEmpty &&
//                                             passwordUsinConfirm
//                                                 .text
//                                                 .isNotEmpty) {
//                                           try {
//                                             final credential = await FirebaseAuth
//                                                 .instance
//                                                 .createUserWithEmailAndPassword(
//                                                   email: emailUsing.text,
//                                                   password: passwordUsing.text,
//                                                 );
//                                             FirebaseAuth.instance.currentUser!
//                                                 .sendEmailVerification();
//                                             Navigator.of(
//                                               context,
//                                             ).pushReplacement(
//                                               MaterialPageRoute(
//                                                 builder:
//                                                     (context) => Acceuilpage(),
//                                               ),
//                                             );
//                                           } on FirebaseAuthException catch (e) {
//                                             if (e.code == 'weak-password') {
//                                               toastification.show(
//                                                 type: ToastificationType.error,

//                                                 context:
//                                                     context, // optional if you use ToastificationWrapper
//                                                 title: Text(
//                                                   "The password provided is too weak.",
//                                                 ),
//                                                 autoCloseDuration:
//                                                     const Duration(seconds: 5),
//                                               );
//                                             } else if (e.code ==
//                                                 'email-already-in-use') {
//                                               toastification.show(
//                                                 type: ToastificationType.error,
//                                                 context:
//                                                     context, // optional if you use ToastificationWrapper
//                                                 title: Text(
//                                                   "The account already exists for that email.",
//                                                 ),
//                                                 autoCloseDuration:
//                                                     const Duration(seconds: 5),
//                                               );
//                                             }
//                                           } catch (e) {
//                                             toastification.show(
//                                               type: ToastificationType.error,
//                                               context: context,
//                                               title: Text("$e"),
//                                               autoCloseDuration: const Duration(
//                                                 seconds: 5,
//                                               ),
//                                             );
//                                           }
//                                         } else {
//                                           toastification.show(
//                                             type: ToastificationType.error,

//                                             context: context,
//                                             title: Text(
//                                               "entrer tout les champ",
//                                             ),
//                                             autoCloseDuration: const Duration(
//                                               seconds: 5,
//                                             ),
//                                           );
//                                         }
//                                       },
//                                       minWidth: 200,
//                                       child: Text(
//                                         "Sign up",
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: 18,
//                                         ),
//                                       ),
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(6),
//                                       ),
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
