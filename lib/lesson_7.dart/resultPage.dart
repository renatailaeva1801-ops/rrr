import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String name;
  

  const ResultPage ({
    super.key,
    required this.name
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(" данные пользователя"),
      ),
      body: Padding(padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("имя: $name"),
          
        ],
      ),
      ),
    );
  }
}