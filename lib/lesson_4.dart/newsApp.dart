import 'package:flutter/material.dart';
import 'package:flutter_lesson_2/lesson_4.dart/newsHome.dart';

class NewsApp  extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromARGB(255, 14, 224, 119),
        scaffoldBackgroundColor: Colors.white24,
        textTheme: TextTheme(
          titleLarge: TextStyle(fontSize: 18, 
          fontWeight: FontWeight.bold
          ),
          bodyMedium: TextStyle(fontSize: 16),

        )
      ),
      home: NewsHome(),
    );
  }

}