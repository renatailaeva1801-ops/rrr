import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_lesson_2/lesson_3.dart/colculatorScreen.dart';

class ColculatorApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ColculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }


}
