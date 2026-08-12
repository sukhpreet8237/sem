import 'package:flutter/material.dart';

class A4page extends StatelessWidget {

   final Widget child;

   const A4page({required this.child});

   @override
   Widget build(BuildContext context) {
     return Container(
       width: 800,        // A4 ratio feels
       margin: const EdgeInsets.only(bottom: 30),
       padding: const EdgeInsets.all(24),
       decoration: BoxDecoration(
         color: Colors.white,
         border: Border.all(color: Colors.black),
         boxShadow: [
           BoxShadow(
             color: Colors.black.withOpacity(0.15),
             blurRadius: 12,
             offset: const Offset(0, 4),
           )
         ]
       ),
       child: child,
     );
   }
}