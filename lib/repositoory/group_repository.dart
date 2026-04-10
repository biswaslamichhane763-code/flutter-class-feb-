


import 'dart:convert';

import 'package:http/http.dart';
import 'package:stateclasswork/group/group_model.dart';
import 'package:http/http.dart'as http;

class GroupRepository {
  final String _groupUrl = "http://192.168.18.55:8000/api/Group";
  final String token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxNGQxNTE0ZS1iYWY4LTRmZGEtOGU2Zi05OTdiYmY1ZmNkYzIiLCJlbWFpbCI6ImhpQGdtYWlsLmNvbSIsImp0aSI6ImE3MzQ1MjhiLWE5Y2UtNDUzOS05MmJkLTdkYmZmN2I2YWFlYyIsImV4cCI6MTc3NTg5ODIxMywiaXNzIjoiZG90bmV0LWF1dGgtYXBpIiwiYXVkIjoiZG90bmV0LWF1dGgtY2xpZW50In0.67WlkpYk6wg-8kF3wDddeo7IeFLAc91fDGoJodZjPDM";

  Future <List<GroupModel>> fetchGroup()async{
    final response = await http.get(Uri.parse(_groupUrl),
    headers: {'Content-Type': 'application/json', 'Authorization': 'Bearer $token'}
    );
    if(response.statusCode==200 || response.statusCode==201){
      final List data = jsonDecode(response.body);
      return data.map((item)=> GroupModel.fromJson(item)).toList();
    }else{
      throw "Exception has occured";
    }
  }
  Future <GroupModel> addGroup(GroupModel group)async{
    final response = await http.post(Uri.parse(_groupUrl),
    headers: {
      'Content-Type':"application/json",
      'Authorization':'Bearer $token'

    },
    body: jsonEncode(group.toJson())
    );
    if(response.statusCode==200 || response.statusCode == 201){
      final Map<String, dynamic> data = jsonDecode(response.body);
      return GroupModel.fromJson(data);
    }else{
      throw "Exception has occured";
    }
  }
    Future <GroupModel> updateGroup(GroupModel group, int id)async{
    final response = await http.put(Uri.parse("$_groupUrl/$id"),
    headers: {
      'Content-Type':"application/json",
      'Authorization':'Bearer $token'

    },
    body: jsonEncode(group.toJson())
    );
    if(response.statusCode==200 || response.statusCode == 201){
      final Map<String, dynamic> data = jsonDecode(response.body);
      return GroupModel.fromJson(data);
    }else{
      throw "Exception has occured";
    }
  }

  Future <void> deleteGroup(int id)async{
    final response = await http.delete(Uri.parse("$_groupUrl/$id"),
    headers: {
         'Content-Type':"",
      'Authorization':'Bearer $token'
    }
    );
        if(response.statusCode==200 || response.statusCode == 201){
   throw "Sucessfully deleted"; 
    }else{
      throw "Exception has occured";
    }
    
  }
  
}