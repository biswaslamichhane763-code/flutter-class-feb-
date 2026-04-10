


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/model/product_model.dart';
import 'package:stateclasswork/provider/card_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartprovider = Provider.of<CardProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Cart"),
      ),

      body: ListView.builder(
        itemCount: cartprovider.carData.length,
        itemBuilder: (context, index){
        final data = cartprovider.carData[index];
        return ListTile(
        leading: CircleAvatar(
          backgroundImage: AssetImage(data.product.imagepath),
          
        ),
        title: Text(data.product.name),
        subtitle: Row(
          children: [
            Text(data.product.price),
            Row(children: [
              IconButton(onPressed: (){
                cartprovider.decreamentQuantity(data);
              }, icon: Icon(Icons.remove)),
              Text(data.quantity.toString()),
              IconButton(onPressed: (){
                cartprovider.increamentQuantity(data);
              }, icon: Icon(Icons.add))
            ],)
          ],
        ),

      );
      }),
    );
  }
}