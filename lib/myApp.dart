import 'package:flutter/material.dart';

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: Row(
        children: [
          Expanded(child: Container(
            width: 120,
            height: 50,
            color: Colors.purpleAccent,
            child: Center(child: Text("A"),),
          ),),
          
          Expanded(child: Container(
            width: 360,
            height: 50,
            color: const Color.fromARGB(255, 23, 189, 73),
            child: Center(child: Text("b"),),
          ),),
          
          Expanded(child: Container(
            width: 120,
            height: 50,
            color: const Color.fromARGB(255, 42, 63, 215),
            child: Center(child: Text("c"),),
          ),),
          
        ],

      ),
    ),

   );
  }


 


}