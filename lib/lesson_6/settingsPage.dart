import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Настройки"),
      ),
      body: ListView(
        children: [
           ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundColor: Color(0xFF2AABEE),
              child: Icon(Icons.person, color: Colors.white, size: 35),
            ),
            title: Text(
              "Пользователь",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            subtitle: Text("+996 555 55 55 55"),
          ),
           Divider(),
           Padding(
            padding: EdgeInsets.only(left: 16, top: 8, bottom: 8),
            child: Text(
              "Параметры",
              style: TextStyle(
                color: Color(0xFF2AABEE),
                fontWeight: FontWeight.bold,
              ), 
            ),
          ),
          ListTile(
            leading:  Icon(Icons.notification_add),
            title:  Text("настройки уведомлений"),
            onTap: () {},
          ),
          ListTile(
            leading:  Icon(Icons.lock),
            title:  Text("Конфиденциальность"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.data_saver_on),
            title: const Text("Данные"),
            onTap: () {},
          ),
          
        ],
      ),
    );
  }
}