

import 'package:flutter/material.dart';
import 'package:stateclasswork/model/todo_model.dart';

class TodoProvider extends ChangeNotifier{


  List<TodoModel> _todos = [];
  List<TodoModel> get todos => _todos;



  void addTodos (String titles){
    _todos.add(TodoModel(title: titles));
    notifyListeners();
  }

  void removeTodo (int index){
    _todos.removeAt(index);
    notifyListeners();
  }

}