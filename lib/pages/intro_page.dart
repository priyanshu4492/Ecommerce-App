import 'package:ecomerceapp/components/my_buttons.dart';
import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //logo
           Image.asset('assets/shopAPP/logo3.png'),
           
        
            //title
            const Text(
              "QUICKART",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 44,color: Colors.deepOrangeAccent),
            ),
        
            const SizedBox(height: 10),
            //subtitle
            Text(
              "Premium Quality Products",
              style: TextStyle(
                color: Colors.white
              ),
            ),
            const SizedBox(height: 25,),
            //button
            MyButtons(onTap: ()=> Navigator.pushNamed(context, '/shop_page'), child: Icon(Icons.arrow_forward,size: 30,)),
          ],
        ),
      ),
    );
  }
}
