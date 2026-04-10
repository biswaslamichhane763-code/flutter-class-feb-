


import 'package:flutter/material.dart';

class NumberProvider  extends ChangeNotifier{
  int _number =0;

  int get number => _number;

  void increament (){
    _number ++;
    notifyListeners();
  }

  void decrement (){
    _number --;
    notifyListeners();
  }
}