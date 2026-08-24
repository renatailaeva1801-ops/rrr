import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class StackApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Stack(
          children: [
            Image.asset("images/shoes.jpg"),
            Positioned(
              top: 10,
              right: 10,
              child: Text("sale 50%", style: TextStyle(color: Colors.red,
              fontSize: 19, fontWeight: FontWeight.bold),))

          ],
        ),
      ),
    );
  }
}