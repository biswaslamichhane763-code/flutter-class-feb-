import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/group/group_model.dart';
import 'package:stateclasswork/provider/group_provider.dart';


class AddGroupScreen extends StatefulWidget {
  const AddGroupScreen({super.key});

  @override
  State<AddGroupScreen> createState() => _AddGroupScreenState();
}

class _AddGroupScreenState extends State<AddGroupScreen> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _imageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final groupProvider = Provider.of<GroupProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Add group screen")),
      body: Column(
        children: [
          Text("Enter the Name"),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _imageController,

              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.blue.shade400),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.blue.shade800),
                ),
              ),
            ),
          ),

          Text("Enter the Image Url"),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _nameController,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.blue.shade400),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.blue.shade800),
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              final success = await groupProvider.addGroup(
                GroupModel(
                  name: _nameController.text,
                  simplifyByDefault: true,
                  imageUrl: _imageController.text,
                ),
              );
              if (success) {
                Navigator.pop(context);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Sucess")));
              } else {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Failed")));
              }
            },
            child: Text("Submit"),
          ),
        ],
      ),
    );
  }
}
