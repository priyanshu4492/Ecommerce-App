import 'package:ecomerceapp/models/product.dart';
import 'package:ecomerceapp/models/shop.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  //remove item form cart
  void removeItemFromCart( BuildContext context,Product product){
//show a dialog box to ask user to confirm to add to cart
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text("remove this item to your cart?"),
        actions: [
          //cancel button
          MaterialButton(
            onPressed: () => Navigator.pop(context),
            child: Text("cancel"),
          ),
          //yes button
          MaterialButton(
            onPressed: () {
              //pop dialog box
              Navigator.pop(context);
              
              //add to cart
              context.read<Shop>().removeFromCart(product);
              
            },
            child: Text("yes"),
          ),
        ],
      ));
  }

  @override
  Widget build(BuildContext context) {

    //get acces to cart
   final cart = context.watch<Shop>().cart;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Column(
        children: [
          //cart list 
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context,index){
            //get individual item in cart
            final item = cart[index];

            //return as a cart tile ui
            return ListTile(
              title: Text(item.name),
              subtitle: Text(item.price.toString()),
              trailing: IconButton(onPressed: ()=> removeItemFromCart(context,item), icon: Icon(Icons.remove)),
            );
          }))
        ],
      ),
    );
  }
}
