import 'package:flutter/material.dart';
import 'package:flutter_lesson_2/productCard.dart';

class ProductApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("товары"),
          backgroundColor: const Color.fromARGB(221, 244, 10, 154),
          centerTitle: true,
        ),
        body: Padding(padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: ProductCard(
                  image:"images/5190950521546676564.jpg", 
                title: "Leather bag",
                 price: "\$200",
                 sale: true, 
                 category: 'bags',
                  rating: 2,),
                ),
                SizedBox(width: 12,),
                Expanded(child: ProductCard(
                  image:"images/shoes.jpg", 
                title: "denim sneakers",
                 price: "\$300", 
                 category: 'shoes', 
                 rating: 3,),
                ),

              
                
                
              ],
            ),
            SizedBox(height: 10,),

            Row(
              children: [
                Expanded(child: ProductCard(
                  image:"images/5190950521546676566.jpg", 
                title: "Amazfit BIP6",
                 price: "\$250",
                 sale: true, 
                 category: 'smartwatch',
                  rating: 5,),
                ),
                SizedBox(width: 12,),
                Expanded(child: ProductCard(
                  image:"images/s.jpg", 
                title: "headphones",
                 price: "\$300", 
                 category: 'mobile accessories', 
                 rating: 4,),
                ),
                ],

            )
          ],
        ),
        ),
      ),

    );
  }

}