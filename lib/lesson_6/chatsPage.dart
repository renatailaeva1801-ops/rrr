import 'package:flutter/material.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 2),

        ListTile(
          leading: CircleAvatar(
            radius: 30,
            backgroundColor: const Color.fromARGB(255, 5, 159, 236),
            child: Icon(Icons.person, size: 35),
          ),
          title: Text(
            "Jim",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            "Привет! Как дела?",
            style: TextStyle(color: Colors.grey),
          ),
          trailing: Text("14:32", style: TextStyle(color: Colors.grey)),
        ),
        SizedBox(height: 2),
        Divider(),
        SizedBox(height: 2),

        ListTile(
          leading: CircleAvatar(
            radius: 30,
            backgroundColor: const Color.fromARGB(255, 5, 159, 236),
            child: Icon(Icons.person, size: 35),
          ),
          title: Text(
            "Nina",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            "Отправила файлы",
            style: TextStyle(color: Colors.grey),
          ),
          trailing: Text("12:15", style: TextStyle(color: Colors.grey)),
        ),
        SizedBox(height: 2),
        Divider(),
        SizedBox(height: 2),

        ListTile(
          leading: CircleAvatar(
            radius: 30,
            backgroundColor: const Color.fromARGB(255, 5, 159, 236),
            child: Icon(Icons.person, size: 35),
          ),
          title: Text(
            "Bob",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            "Созвонимся позже",
            style: TextStyle(color: Colors.grey),
          ),
          trailing: Text("вчера", style: TextStyle(color: Colors.grey)),
        ),
        SizedBox(height: 2),
        Divider(),
      ],
    );
  }
}
