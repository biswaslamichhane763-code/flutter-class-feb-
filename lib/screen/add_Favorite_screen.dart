

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stateclasswork/provider/product_provider.dart';
import 'package:stateclasswork/screen/cart_screen.dart';
import 'package:stateclasswork/screen/favorite_screen.dart';
import 'package:stateclasswork/screen/product_details_screen.dart';

class AddFavorite extends StatefulWidget {
  const AddFavorite({super.key});

  @override
  State<AddFavorite> createState() => _AddFavoriteState();
}

class _AddFavoriteState extends State<AddFavorite> {
  TextEditingController _searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Add favorite Screen"),
      actions: [IconButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (_)=> CartScreen()));
      }, icon: Icon(Icons.favorite))],
      ),
      body: Column(
        children: [
       TextField(
        controller: _searchController,
        onChanged: (value){
          productProvider.search(value);
        },
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          hintText: "Search"
          
        ),
       ),
          
          productProvider.filteredData.isEmpty? Center(child: CircularProgressIndicator(),): ListView.builder(
            shrinkWrap: true,
            itemCount: productProvider.filteredData.length,
            itemBuilder: (context, index){
              final data = productProvider.filteredData[index];
            return ListTile(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_)=> ProductDetailsScreen(product: data,)));
              },
              leading: CircleAvatar(
                backgroundImage: AssetImage(productProvider.filteredData[index].imagepath),
              ),
              title: Text(productProvider.filteredData[index].name),
              subtitle: Text(data.price),
              trailing: IconButton(onPressed: (){
                
                productProvider.toggleFavorate(data);
              }, icon: Icon(productProvider.isFavorate(data)?Icons.favorite: Icons.favorite_outline,
              
              color: productProvider.isFavorate(data)? Colors.red: null,
              
              )),
            );
          }),
        ],
      ),
    );
  }
}


