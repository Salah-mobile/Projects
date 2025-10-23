//import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toastification/toastification.dart';
import 'dart:io';


class EditProfileformateur extends StatefulWidget {
  const EditProfileformateur({super.key});

  @override
  State<EditProfileformateur> createState() => _EditProfileformateurState();
}

class _EditProfileformateurState extends State<EditProfileformateur> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();

  String? userName;
  String? emailUser;
  String? imageUserUrl;
  @override
  void initState() {
    super.initState();

    fetchData();
  }

  void fetchData() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final docSnapshot =
        await FirebaseFirestore.instance.collection('User').doc(uid).get();

    if (docSnapshot.exists) {
      final data = docSnapshot.data();
      setState(() {
        emailUser = data?['email'];
        userName = data?['UserName'];
        imageUserUrl = data?['ImageUrl'];
      });
    }
  }

  File? file;

  getImageProfile() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      file = File(image.path);
      setState(() {});

      try {
        final cloudinary = CloudinaryPublic(
          'dehxyyd7z',
          'yallaLearn',
          cache: false,
        );

        CloudinaryResponse response = await cloudinary.uploadFile(
          CloudinaryFile.fromFile(
            image.path,
            resourceType: CloudinaryResourceType.Image,
          ),
        );

        final imageUrl = response.secureUrl;

        // Update image URL in Firestore
        final uid = FirebaseAuth.instance.currentUser!.uid;
        await FirebaseFirestore.instance.collection('User').doc(uid).update({
          'ImageUrl': imageUrl,
        });

        setState(() {
          imageUserUrl = imageUrl;
        });

        toastification.show(
          type: ToastificationType.success,
          context: context,
          title: Text("Image uploaded successfully!"),
        );
        //print("✅ Image uploaded: ${response.secureUrl}");

      } catch (e) {
        print("Cloudinary upload error: $e");
        toastification.show(
          context: context,
          type: ToastificationType.error,
          title: Text("Error uploading image: $e"),
        );
      }
    }
  }

  @override
  Widget build(Object context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "edite le profil",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 20),

            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween, 
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(shape: BoxShape.circle),
                          child: ClipOval(
                            child:
                                imageUserUrl != null
                                    ? Image.network(
                                      imageUserUrl!,
                                      fit: BoxFit.cover,
                                      width: 80,
                                      height: 80,
                                    )
                                    : Icon(
                                      Icons.person,
                                      size: 40,
                                    ), // Default icon if null
                          ),
                        ),

                        IconButton(
                          icon: Icon(
                            Icons.upload,
                            size: 40,
                            color: Colors.blue,
                          ),
                          onPressed: () => getImageProfile(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10),
            TextField(
              controller: name,
              decoration: InputDecoration(
                labelText: "$userName",
                hintStyle: TextStyle(color: Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(color: Colors.blue),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(
                    color: const Color.fromARGB(255, 50, 50, 50),
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(color: Colors.red),
                ),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: email,
              decoration: InputDecoration(
                labelText: "$emailUser",
                hintStyle: TextStyle(color: Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(color: Colors.blue),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 50, 50, 50),
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(40),
                  borderSide: BorderSide(color: Colors.red),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: MaterialButton(
                height: 40,
                onPressed: () async {
                  if (email.text.isNotEmpty && name.text.isNotEmpty) {
                    final uid = FirebaseAuth.instance.currentUser!.uid;

                    await FirebaseFirestore.instance
                        .collection('User')
                        .doc(
                          uid,
                        ) // Tu peux remplacer par l’ID réel de l'utilisateur
                        .update({'UserName': name.text, 'email': email.text});
                    toastification.show(
                      type: ToastificationType.error,
                      title: Text("C'est edit"),
                      autoCloseDuration: const Duration(seconds: 5),
                    );
                  } else {
                    toastification.show(
                      type: ToastificationType.error,
                      title: Text("entrer les chambes"),
                      autoCloseDuration: const Duration(seconds: 5),
                    );
                  }
                },
                minWidth: 200,
                child: Text(
                  "Edit",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                color: Colors.lightBlueAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
