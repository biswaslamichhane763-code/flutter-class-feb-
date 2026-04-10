


import 'package:flutter/material.dart';
import 'package:stateclasswork/model/cart_item_model.dart';
import 'package:stateclasswork/model/product_model.dart';

class CardProvider extends ChangeNotifier{
  List<CartItemModel> _cardData = [];
  List <CartItemModel> get carData => _cardData;

  int _number =1;
  int get number => _number;

  void increment(){
    _number ++;
    notifyListeners();
  }

  void decreament (){
    if (_number>1){
      _number --;
    }
    notifyListeners();
  }

  void addToCart(ProductModel product){
   final index = _cardData.indexWhere((item)=>item.product == product);

   if(index == 0){
    _cardData[index].quantity += _number;
   }else{
    _cardData.add(CartItemModel(product: product, quantity: _number));
   }
   notifyListeners();
  }

  void increamentQuantity(CartItemModel item){
    item.quantity ++;
    notifyListeners();
  }

  void decreamentQuantity (CartItemModel item){
    if(item.quantity> 1){
      item.quantity --;
    }else{
      _cardData.remove(item);
    }
    notifyListeners();
  }

}