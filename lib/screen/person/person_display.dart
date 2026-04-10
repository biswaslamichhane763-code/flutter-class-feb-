


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/model/person_model.dart';
import 'package:stateclasswork/provider/auth_provider.dart';
import 'package:stateclasswork/provider/person_provider.dart';
import 'package:stateclasswork/screen/person/add_person_screen.dart';

class PersonDisplayScreen extends StatefulWidget {
  const PersonDisplayScreen({super.key});

  @override
  State<PersonDisplayScreen> createState() => _PersonDisplayScreenState();
}

class _PersonDisplayScreenState extends State<PersonDisplayScreen> {
  @override
  Widget build(BuildContext context) {
    final personProvider = Provider.of<PersonProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Person Display Screen"),
        actions: [
          IconButton(onPressed: ()async{
            await authProvider.LogOut();
          }, icon: Icon(Icons.bus_alert))
        ],
      ),
    body: ListView.builder(
      itemCount: personProvider.personData.length,
      itemBuilder: (context, index){
        final data = personProvider.personData[index];
      return ListTile(
        title: Text("name: ${data.name}"),
        subtitle: Text("age: ${data.age} profession: ${data.profession}"),
        trailing: PopupMenuButton(
          onSelected: (value)async{
            if (value == 'edit'){
              final nameController = TextEditingController(text: data.name );
              final ageController = TextEditingController(text: data.age.toString());
              final professionController = TextEditingController(text: data.profession);
              
             showDialog(context: context, builder: (context)=>AlertDialog(
              title: Text("Edit Person"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                TextField(controller: nameController,),
                TextField(controller: ageController,),
                TextField(controller: professionController,),
                Row(children: [
                  ElevatedButton(onPressed: (){
                    Navigator.pop(context);
                  }, child: Text("Cancel")),
                  ElevatedButton(onPressed: ()async{
                    await personProvider.updatePerson(PersonModel(id: data.id, name: nameController.text, age: int.tryParse(ageController.text), profession: professionController.text));
                    
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Updated")));
                     Navigator.pop(context);
                  }, child: Text("Update")),
                ],)
              ],),
             ));

            }else{
             await personProvider.deletePerson(data.id!);
            }
          },
          itemBuilder: (context)=>[
          PopupMenuItem(child: Text("edit"), value: "edit",),
          PopupMenuItem(child: Text("delete"), value: "delete",),
        
          
        ]),
      );
    }),
    );
  }
}