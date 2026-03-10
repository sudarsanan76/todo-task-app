import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  final FirebaseAuth _firebaseInstance = FirebaseAuth.instance;

  // sign in with email and password
  Future<User?> signIn(String email, String password) async {
    try {
      // get the firebase result
      UserCredential result = await _firebaseInstance
          .signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      // catch error
      print(e.toString());
      return null;
    }
  }

  // this signup is for new users to create an account
  Future<User?> signUp(String email, String password) async {
    try {
      UserCredential result = await _firebaseInstance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      print("Registration Error: $e");
      return null;
    }
  }
}
