



import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:stateclasswork/auth/auth_services.dart';

class AuthProvider extends ChangeNotifier{
  User? _user;
  User? get user => _user;
  bool _isObscure = true;
  bool get isObscure => _isObscure;
  AuthServices _services = AuthServices();

  AuthProvider(){
    _user = _services.currentUser;
  }

  void toggleVisiblity(){
    _isObscure =!isObscure;
    notifyListeners();
  }

  Future<bool> signUp(String email, String password, String username)async{
    _user =  await _services.signUp(email, password, username);
    notifyListeners();
    return true;
  }

  Future<bool> signIn(String email, String password)async{
   _user = await _services.signIn(email, password);
   notifyListeners();
   return true;

  }

  Future <void> LogOut() async{
   await _services.LogOut();
   _user = null;
   notifyListeners();
  }
}