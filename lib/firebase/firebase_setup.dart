import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

Future<void> setupFirebase() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Set the correct Firebase Realtime Database URL here
  FirebaseDatabase.instance.databaseURL = 'https://trial-ed22b-default-rtdb.asia-southeast1.firebasedatabase.app/';
}
