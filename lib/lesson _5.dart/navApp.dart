import 'package:flutter/material.dart';

class NavApp  extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstPage(),
    );
  }
}

class FirstPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("первфй экран"),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => SecondPage()),
          );
        }, child: Text("перейти на второй экран")),
      ),
    );
  }

}

class SecondPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("второй экран"),
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => ThirdPage()),
          );
        }, child: Text("перейти на третий экран")),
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
       child: Text("вкрнуться к началу ")),
      ),
    );
  }

}
