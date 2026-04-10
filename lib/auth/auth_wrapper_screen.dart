


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/provider/auth_provider.dart';
import 'package:stateclasswork/screen/login/login_in.dart';
import 'package:stateclasswork/screen/person/person_display.dart';

class AuthWrapperScreen extends StatelessWidget {
  const AuthWrapperScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    if(authProvider.user == null){
      return SiginScreen();
    }else{
      return PersonDisplayScreen();
    }
  }
}