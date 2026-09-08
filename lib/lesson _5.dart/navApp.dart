import 'package:flutter/material.dart';

class NavApp  extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class FirstPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 235, 131, 211),
      appBar: AppBar(
        title: Text("First Page", 
        style: TextStyle(
          fontFamily: "haFont", 
          fontSize: 30, 
          color: Colors.purpleAccent),
          ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 10, 10, 10)
      ),
      body: 
      
      Center(
        child: ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => SecondPage()),
          );
        },
        style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
         child: Text("go to second page", style: TextStyle(color: Colors.purpleAccent, fontFamily: "haFont")),
        ),
      ),
    );
  }

}

class SecondPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 236, 116, 214),
      appBar: AppBar(
        title: Text("Second Page", 
        style: TextStyle(
          fontSize: 30, 
          fontFamily: "haFont", 
          color: Colors.purpleAccent),),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => ThirdPage()),
          );
        },
        style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
         child: Text("go to third page", style: TextStyle(
          fontFamily: "haFont", 
          fontSize: 25,
          color: Colors.purpleAccent),)),
      ),
    );
  }

}


class ThirdPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("третий экран"),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          Navigator.popUntil(context, (route) => route.isFirst);
        },
       child: Text("вернуться к началу ")),
      ),
    );
  }

}


