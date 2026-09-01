import 'package:flutter/material.dart';

class PegeViewApp  extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Example"),
          backgroundColor: Colors.cyan,
          centerTitle: true,
        ),
        body: PageView(
          children: [
            page("welcome", const Color.fromARGB(255, 215, 9, 81)),
            page("go development", Colors.purple),
            page("with flutter", const Color.fromARGB(255, 18, 151, 11)),
          ],
        ),
      ),
    );
  }

}

Widget page(String text, Color color){
  return Container(
    color: color,
    child: Center(
      child: Text(text, style: TextStyle(
        fontSize: 28, 
        color: Colors.white,
        fontWeight: FontWeight.bold
      ))),
  );
}