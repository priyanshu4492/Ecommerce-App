import 'package:ecomerceapp/models/product.dart';
import 'package:flutter/widgets.dart';

class Shop extends ChangeNotifier {
  //products for sale
  final List<Product> _shop = [
    //product1
    Product(
      description: ' item description',
      name: "product 1",
      price: 99.99,
      imagePath: 'assets/shopApp/bottle.jpg',
    ),
    //product2
    Product(
      description: ' item description',
      name: "product 2",
      price: 99.99,
      imagePath: 'assets/shopApp/bottle.jpg',
    ),
    //product3
    Product(
      description: ' item description',
      name: "product 3",
      price: 99.99,
      imagePath: 'assets/shopApp/bottle.jpg',
    ),
    //product4
    Product(
      description: ' item description',
      name: "product 4",
      price: 99.99,
      imagePath: 'assets/shopApp/bottle.jpg',
    ),
    //product5
    Product(
      description: ' item description',
      name: "product 5",
      price: 99.99,
      imagePath: 'assets/shopApp/bottle.jpg',
    ),
    //product6
    Product(
      description: ' item description',
      name: "product 6",
      price: 99.99,
      imagePath: 'assets/shopApp/bottle.jpg',
    ),
    //product7
    Product(
      description: ' item description',
      name: "product 7",
      price: 99.99,
      imagePath: 'assets/shopApp/bottle.jpg',
    ),
    //product8
    Product(
      description: ' item description',
      name: "product 8",
      price: 99.99,
      imagePath: 'assets/shopApp/bottle.jpg',
    ),
    //product9
    Product(
      description: ' item description',
      name: "product 9",
      price: 99.99,
      imagePath: 'assets/shopApp/bottle.jpg',
    ),
  ];

  //user cart
  List<Product> _cart = [];

  //get product list

  List<Product> get shop => _shop;

  //get user cart
  List<Product> get cart => _cart;

  //add item to cart
  void addToCart(Product item) {
    _cart.add(item);
    notifyListeners();
  }

  //remove item from cart
  void removeFromCart(Product item) {
    _cart.remove(item);
    notifyListeners();
  }
}
