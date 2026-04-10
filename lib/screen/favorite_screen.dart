

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/provider/product_provider.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productprovider = Provider.of<ProductProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Favorate screen"),),

      body: ListView.builder(
        itemCount: productprovider.favorates.length,
        itemBuilder: (context, index){
        final data = productprovider.favorites[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage(data.imagepath),
            
          ),
          title: Text(data.name),
          subtitle: Text(data.price),
          trailing: IconButton(onPressed: (){
            productprovider.removeFavorate(data);
          }, icon: Icon(Icons.favorite, color: Colors.red,)),
        );
      }),
    );
  }
}