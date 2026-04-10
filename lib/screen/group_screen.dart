import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/group/group_model.dart';
import 'package:stateclasswork/provider/group_provider.dart';
import 'package:stateclasswork/screen/group_add.dart';


class GroupScreen extends StatefulWidget {
  const GroupScreen({super.key});

  @override
  State<GroupScreen> createState() => _GroupScreenState();
}

class _GroupScreenState extends State<GroupScreen> {
  @override
  Widget build(BuildContext context) {
    final groupProvider = Provider.of<GroupProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Group Display Screen"),
      actions: [
        IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (_)=> AddGroupScreen()));
        }, icon: Icon(Icons.add))
      ],
      ),
      body: ListView.builder(
        itemCount: groupProvider.groupData.length,
        itemBuilder: (context, index) {
          final data = groupProvider.groupData[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(data.imageUrl ?? ""),
            ),
            title: Text(data.name ?? "N/A"),
            subtitle: Text("Simplify: ${data.simplifyByDefault}"),
            trailing: PopupMenuButton(
              onSelected: (value) async {
                if (value == 'edit') {
                  final _nameController = TextEditingController(
                    text: data.name,
                  );
                  final _imageController = TextEditingController(
                    text: data.imageUrl,
                  );

                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Edit name and image"),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextField(controller: _nameController),
                          TextField(controller: _imageController),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text("Cancel"),
                              ),
                              SizedBox(width: 12),
                              ElevatedButton(
                                onPressed: () async {
                                  await groupProvider.updateGroup(
                                    GroupModel(
                                      id: data.id,
                                      name: _nameController.text,
                                      simplifyByDefault: data.simplifyByDefault,
                                      imageUrl: _imageController.text,
                                    ),
                                    data.id!,
                                  );

                                  Navigator.pop(context);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Updated")),
                                  );
                                },
                                child: Text("Done"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  await groupProvider.deleteGroup(data.id!);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(child: Text("Edit"), value: "edit"),
                PopupMenuItem(child: Text("Delete"), value: "delete"),
              ],
            ),
          );
        },
      ),
    );
  }
}
