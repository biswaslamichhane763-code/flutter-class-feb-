




import 'package:flutter/material.dart';
import 'package:stateclasswork/model/product_model.dart';


class ProductProvider extends ChangeNotifier{
  List <ProductModel> _products = [];
  List <ProductModel> get products => _products;

  List <ProductModel> _favorates = [];
  List<ProductModel> get favorates => _favorates;
  
  List<ProductModel> _filteredData = [];
  List<ProductModel> get filteredData => _filteredData;

  String _query = '';

  List<ProductModel> _favorites= [];
  List<ProductModel> get favorites => _favorites;
  
  ProductProvider (List<ProductModel> initialData){
  _products = initialData;
  _filteredData = initialData;
  }

  void search(String value){
    _query = value.toLowerCase();

    if(_query.isEmpty){
      _filteredData = _products;

    }else{
      _filteredData = _products.where((item)=>item.name.toLowerCase().contains(_query)).toList();
    }
    notifyListeners();
  }
  

  bool isFavorate (ProductModel product){
    return _favorites.contains(product);
  }

  void toggleFavorate(ProductModel product){
    if(isFavorate(product)){
      _favorites.remove(product);

    }else{
      _favorites.add(product);
    }
    notifyListeners();
  }

  void removeFavorate (ProductModel product){
    _favorites.remove(product);
    notifyListeners();
  }

  
}