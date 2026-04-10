


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/esewa/esewa_repository.dart';
import 'package:stateclasswork/model/product_model.dart';
import 'package:stateclasswork/provider/card_provider.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CardProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Details Screen"),
      ),
      body: ListTile(
        leading: CircleAvatar(
          backgroundImage: AssetImage(product.imagepath),
          
        ),
        title: Text(product.name),
        subtitle: Row(
          children: [
            Text(product.price),
            Row(children: [
              IconButton(onPressed: (){
                cartProvider.decreament();
              }, icon: Icon(Icons.remove)),
              Text(cartProvider.number.toString()),
              IconButton(onPressed: (){
                cartProvider.increment();
              }, icon: Icon(Icons.add))
            ],)
          ],
        ),
        trailing: ElevatedButton(onPressed: (){
          // cartProvider.addToCart(product);
          // Navigator.pop(context);

          EsewaRepository _repository = EsewaRepository();

          _repository.pay(product.id, product.name, product.price, (message, color){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("data")));
          });
        }, child: Text("Payment")),
      )
    );
  }
}