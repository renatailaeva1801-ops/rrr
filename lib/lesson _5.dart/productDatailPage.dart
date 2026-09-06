import 'package:flutter/material.dart';

class ProductDatailPage extends StatelessWidget{
  final String title;
  final String desc;
  final String imageUrl;

  ProductDatailPage({
    required this.title,
    required this.desc,
    required this.imageUrl

  });

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      title: Text(title),
    ),
   );
  }

  
}