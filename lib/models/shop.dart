import 'package:ecomerceapp/models/product.dart';
import 'package:flutter/widgets.dart';

class Shop extends ChangeNotifier {
  //products for sale
  final List<Product> _shop = [
    //product1
    Product(
      description:
          ' Milton drink better with better product and make youreself healthy',
      name: "Milton Bottles",
      price: 1.99,
      imagePath: 'assets/shopAPP/bottle2.jpg',
    ),
    //product2
    Product(
      description: 'Brings the movie environment to your ears LIMITES EDITION',
      name: "Realme Buds 2 ",
      price: 10.99,
      imagePath: 'assets/shopAPP/buds.jpg',
    ),
    //product3
    Product(
      description:
          'Nexon Cycles chase your dreams as faster as you can with Nexon',
      name: "Nexon Cycle",
      price: 40.99,
      imagePath: 'assets/shopAPP/cycle.jpg',
    ),
    //product4
    Product(
      description: 'boats Headsets easy comfortable with great audio quality ',
      name: "Headsets",
      price: 15.99,
      imagePath: 'assets/shopAPP/music.jpg',
    ),
    //product5
    Product(
      description: 'Sonata Watch builds in perfection with love ',
      name: "Sonata Watch",
      price: 99.99,
      imagePath: 'assets/shopAPP/watch.jpg',
    ),
    //product6
    Product(
      description:
          '  Nexon Cycles chase your dreams as faster as you can with Nexon',
      name: "Nexon Cycles",
      price: 30.99,
      imagePath: 'assets/shopAPP/cycle.jpg',
    ),
    //product7
    Product(
      description:
          ' Milton drink better with better product and make youreself healthy',
      name: "MiltonBottles",
      price: 1.99,
      imagePath: 'assets/shopAPP/bottle2.jpg',
    ),
    //product8
    Product(
      description: 'Sonata Watch builds in perfection with love ',
      name: "Sonata Watch",
      price: 99.99,
      imagePath: 'assets/shopAPP/watch.jpg',
    ),
    Product(
      description:
          'Nexon Cycles chase your dreams as faster as you can with Nexon',
      name: "Nexon Cycle",
      price: 40.99,
      imagePath: 'assets/shopAPP/cycle.jpg',
    ),
  ];

  //ads section
  final List<String> ads = [
    "assets/images/ad1.png",
    "assets/images/ad2.png",
    "assets/images/ad3.png",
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
