

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/provider/number_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final numberProvider = Provider.of<NumberProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("provider class"),
      ),

      body: Center(
        child: Column(
          children: [
            Text("number", style: TextStyle(fontSize: 25),),
            Text(numberProvider.number.toString(), style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: (){
                numberProvider.increament();
              }, child: Text("Increament")),
              SizedBox(width: 25,),
              ElevatedButton(onPressed: (){
                numberProvider.decrement();
              }, child: Text("Decrement")),
            ],
          )
          ],
        ),
      ),
    );
  }
}