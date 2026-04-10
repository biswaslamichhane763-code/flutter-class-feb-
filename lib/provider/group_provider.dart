


import 'package:flutter/material.dart';
import 'package:stateclasswork/group/group_model.dart';
import 'package:stateclasswork/repositoory/group_repository.dart';

class GroupProvider extends ChangeNotifier{

  List<GroupModel> _groupData = [];
  List<GroupModel> get groupData => _groupData;

  GroupRepository _repository = GroupRepository();

  GroupProvider(){
    fetchGroup();
  }

  Future <void> fetchGroup() async{
    _groupData = await _repository.fetchGroup();
    notifyListeners();
  }
  Future<bool> addGroup(GroupModel group)async{
    await _repository.addGroup(group);
    fetchGroup();
    notifyListeners();
    return true;
  }
  Future <bool> updateGroup(GroupModel group, int id)async{
    await _repository.updateGroup(group, id);
    fetchGroup();
    notifyListeners();
    return true;
  }

  Future <void> deleteGroup(int id)async{
    await _repository.deleteGroup(id);
    fetchGroup();
    notifyListeners();
  }
}