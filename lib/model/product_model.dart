
class ProductModel {
  String id;
  String imagepath;
  String name;
  String price;

  ProductModel({required this.imagepath, required this.name, required this.price, required this.id});
}

List<ProductModel> data = [
  ProductModel(imagepath: 'assets/images/bat.png', name: "bat", price: "8000", id: "abc"),
  ProductModel(imagepath: 'assets/images/chair.png', name: "chair", price: "15000", id: "def"),
  ProductModel(imagepath: 'assets/images/shoes.png', name: "coat", price: "9500", id: ""),
  ProductModel(imagepath: 'assets/images/coat.png', name: "shoes", price: "7500", id: "")



];