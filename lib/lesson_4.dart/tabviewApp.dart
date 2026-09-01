import 'package:flutter/material.dart';

class TabViewApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    home: DefaultTabController(
      length: 3, child: Scaffold(
        appBar: AppBar(
          title: Text("App"),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 118, 230, 219),
          bottom: TabBar(tabs: [
            Tab(text: "news",),
            Tab(text: "чаты",),
            Tab(text: "профиль",),
          
          ],
          
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: Text('новости'),),
            Center(child: Text('чаты'),),
            Center(child: Text('профиль'),),
          ]),

      ),
      ),
   );
  }

}