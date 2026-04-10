


import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  final FirebaseAuth _auth = FirebaseAuth.instance;


  Future<User?>signUp(String email, String password, String username)async{
    final UserCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    await UserCredential.user?.updateDisplayName(username);
    await UserCredential.user?.reload();
    await UserCredential.user;
  }

  Future<User?> signIn(String email, String password) async{
    final UserCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
    return UserCredential.user;

  }
  Future<void> LogOut()async{
    await _auth.signOut();
  }
  User? get currentUser => _auth.currentUser;
}