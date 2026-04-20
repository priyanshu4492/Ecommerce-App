import 'package:flutter/material.dart';

class MyButtons extends StatelessWidget {
  final void Function()? onTap;
  final Widget child;
  const MyButtons({super.key, required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
        
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              offset: Offset(-5, -5),
              blurRadius: 3,
              spreadRadius: 2,
              color: Colors.white,
            ),
             BoxShadow(
              offset: Offset(5, 5),
              blurRadius: 3,
              spreadRadius: 2,
              color: Colors.grey.shade100,
            ),
          ]
        ),
        padding: EdgeInsets.all(25),
        child: child),
    );
  }
}
