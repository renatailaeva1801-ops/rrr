import 'package:flutter/material.dart';

class GridWievApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: Text("товары"),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(20),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.65), 
          itemCount: 8,
          itemBuilder: (context, index){
            return Container(
              decoration: BoxDecoration(color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(
                color: Colors.black12, blurRadius: 6
              )],
              ),
              child: Column(
                children: [
                  Expanded(child: Icon(Icons.shopping_bag_rounded, size: 60,)),
                  Text("товар ${index + 1}"),

                  SizedBox(height: 10,),
                ],
              ),
            );
          }
      )
    ),
   );
  }

}