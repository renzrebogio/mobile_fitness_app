import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref();

  Future<void> signUpUser(String email, String password, Map<String, dynamic> userDetails) async {
    UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    User? user = userCredential.user;
    if (user != null) {
      await _dbRef.child('users').child(user.uid).set(userDetails);
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<Map<String, dynamic>> fetchUserData(String uid) async {
    DatabaseEvent event = await _dbRef.child('users').child(uid).once();
    return event.snapshot.value as Map<String, dynamic>;
  }
}
