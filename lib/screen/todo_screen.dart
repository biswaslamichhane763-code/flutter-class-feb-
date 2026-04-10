


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/provider/todo_provider.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController _todoController = TextEditingController();
    final todoProvider = Provider.of<TodoProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("todo screen"),
      ),

      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _todoController,
                  decoration: InputDecoration(
                    hintText: "Enter todo"
                  ),
                ),
              ),

              ElevatedButton(onPressed: (){
              if (_todoController.text.isEmpty){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Please fill the blanks"))
                );
              }else{
                todoProvider.addTodos(_todoController.text);
              }
              }, child: Text("submit"))
            ],
          ),
          ListView.builder(
            shrinkWrap: true,
            itemCount: todoProvider.todos.length,
            itemBuilder: (context, index){
                 return ListTile(
                  title: Text(todoProvider.todos[index].title),
                  trailing: IconButton(onPressed: (){
                    todoProvider.removeTodo(index);
                  }, icon: Icon(Icons.delete)),
                 );
          })
        ],
      ),
    );
  }
}