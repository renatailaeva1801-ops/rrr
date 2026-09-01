import 'package:flutter/material.dart';

class SingleScrollApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
    
      appBar: AppBar(
        title: Text("название статьи"),
        centerTitle: true,
        
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text("заголовок статьи", 
            style: TextStyle(fontSize: 24,
            fontWeight: FontWeight.bold),),
            SizedBox(height: 20,),
            Text('какойто очень длинный текст........\n' * 40),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){}, 
            child: Text('на главную')),
            SizedBox(height: 20,),

          ],
        ),
      ),
    ),
   );
  }


}