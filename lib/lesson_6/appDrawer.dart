import 'package:flutter/material.dart';
import 'package:flutter_lesson_2/lesson_6/callPage.dart';
import 'package:flutter_lesson_2/lesson_6/contactpage.dart';
import 'package:flutter_lesson_2/lesson_6/settingsPage.dart'; 
class AppDrawer extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const AppDrawer({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final telegrammBlue = const Color(0xFF2AABEE);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: 170,
            padding:  EdgeInsets.all(16),
            decoration: BoxDecoration(color: telegrammBlue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children:  [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 45, color: Color(0xFF2AABEE)),
                ),
                SizedBox(height: 12),
                Text(
                  'Пользователь',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '+996 555 55 55 55',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),

          drawerItem(
            context,
            icon: Icons.chat,
            title: "Чаты",
            onTap: () => Navigator.pop(context),
          ),

          drawerItem(
            context,
            icon: Icons.call,
            title: "Звонки",
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CallPage()),
              );
            },
          ),

          drawerItem(
            context,
            icon: Icons.person_2,
            title: "Контакты",
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ContactPage()),
              );
            },
          ),

          const Divider(),

          
          SwitchListTile(
            secondary: Icon(
              isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
            title: const Text("Ночной режим"),
            value: isDarkMode,
            onChanged: onThemeChanged,
          ),

          
          drawerItem(
            context,
            icon: Icons.settings,
            title: "Настройки",
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
            },
          ),

          drawerItem(
            context,
            icon: Icons.help_outlined,
            title: "Помощь",
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
    );
  }
}