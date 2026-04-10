

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/provider/person_provider.dart';

class AddPersonScreen extends StatefulWidget {
  const AddPersonScreen({super.key});

  @override
  State<AddPersonScreen> createState() => _AddPersonScreenState();
}

class _AddPersonScreenState extends State<AddPersonScreen> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _ageController = TextEditingController();
  TextEditingController _professionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final personProvider = Provider.of<PersonProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Add person "),
      ),
      body: Column(
        children: [
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              hintText: "name"
            ),
          ),


          TextField(
            controller: _ageController,
            decoration: InputDecoration(
              hintText: "age"
            ),
          ),


          TextField(
            controller: _professionController,
            decoration: InputDecoration(
              hintText: "profession"
            ),
          ),
        

        ElevatedButton(onPressed: () async{
          final name = _nameController.text;
          final age= int.tryParse(_ageController.text)??0;
          final profession = _professionController.text;

          if(name.isEmpty || age == 0|| profession.isEmpty){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please fill the blanks")));
          }else{
            final sucess = await personProvider.addPerson(name, age, profession);
            if(sucess){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("sucess")));
            }else{
               ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("failed")));
            }
          }
          _nameController.clear();
          _ageController.clear();
          _professionController.clear();
          
        }, child: Text("Submit"))
        ],
      ),
    );
  }
}