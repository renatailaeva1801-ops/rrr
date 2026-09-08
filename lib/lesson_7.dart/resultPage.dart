import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String name;
  final String surname;
  final String phone;
  final String email;
  final String login;

  const ResultPage({
    super.key,
    required this.name,
    required this.surname,
    required this.phone,
    required this.email,
    required this.login,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Данные пользователя"),
      ),
      body: Padding(
        padding:  EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Имя: $name", style:  TextStyle(fontSize: 18)),
             SizedBox(height: 8),
            Text("Фамилия: $surname", style:  TextStyle(fontSize: 18)),
             SizedBox(height: 8),
            Text("Телефон: $phone", style:  TextStyle(fontSize: 18)),
             SizedBox(height: 8),
            Text("Email: $email", style:  TextStyle(fontSize: 18)),
             SizedBox(height: 8),
            Text("Логин: $login", style:  TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}