import 'package:flutter/material.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("звонки")),
      body: Column(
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
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),

            subtitle: Text(
              "вчера",
              style: TextStyle(color: const Color.fromARGB(255, 8, 123, 239)),
            ),

            trailing: Icon(Icons.phone, color: Colors.green, size: 25),
          ),
          SizedBox(height: 2,),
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
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),

            subtitle: Text(
              "вчера",
              style: TextStyle(color: const Color.fromARGB(255, 8, 123, 239)),
            ),

            trailing: Icon(Icons.phone, color: Colors.green, size: 25),
          ),
          SizedBox(height: 2,),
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
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),

            subtitle: Text(
              "вчера",
              style: TextStyle(color: const Color.fromARGB(255, 8, 123, 239)),
            ),

            trailing: Icon(Icons.phone, color: Colors.green, size: 25),
          ),
          SizedBox(height: 2,),
          Divider(),

        ],
      ),
    );
  }
}
