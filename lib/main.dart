import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:trial/view/login/signup_view.dart';

import 'common/color_extension.dart';

Future<void> setupFirebase() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebaseDatabase.instance.databaseURL = 'https://trial-ed22b-default-rtdb.asia-southeast1.firebasedatabase.app/'; // Replace with your actual database URL
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupFirebase(); // Initialize Firebase with custom URL
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Tcolor.primaryColor1,
        fontFamily: "Poppins",
      ),
      home: const SignupView(),
    );
  }
}
