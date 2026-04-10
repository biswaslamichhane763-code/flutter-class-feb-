

import 'package:flutter/material.dart';
import 'package:stateclasswork/model/person_model.dart';
import 'package:stateclasswork/services/person_services.dart';
import 'package:uuid/v4.dart';

class PersonProvider extends ChangeNotifier{
  List<PersonModel> _personData = [];
  List<PersonModel> get personData => _personData;


  PersonServices _services = PersonServices();
    

  PersonProvider(){
    fetchPerson();
  }
  

  void fetchPerson() async{
    _personData = await _services.fetchperson();
    notifyListeners();
  }

Future <bool>  addPerson(String name, int age, String profession)async{
    final person = PersonModel(id: UuidV4().generate(),  
     name: name,
      age: age,
       profession: profession);
       await _services.addPerson(person);
       fetchPerson();
       notifyListeners();
       return true;
  }

  Future <void> updatePerson(PersonModel person) async{
    await _services.updatePerson(person);
    fetchPerson();
   notifyListeners();
  }
  Future <void> deletePerson(String id) async{
    await _services.deletePerson(id);
    fetchPerson();
    notifyListeners();
  }
   

}