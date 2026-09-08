import 'package:flutter/material.dart';
import 'package:flutter_lesson_2/lesson_6/appDrawer.dart';
import 'package:flutter_lesson_2/lesson_6/chatsPage.dart';
import 'package:flutter_lesson_2/lesson_6/callPage.dart';
import 'package:flutter_lesson_2/lesson_6/contactpage.dart';

class Homepage extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const Homepage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<Homepage> createState() => HomepageState();
}

class HomepageState extends State<Homepage> {
  int currentIndex = 0;

  List<Widget> pages = [
    const ChatsPage(),
    const CallPage(),
    const ContactPage(),
  ];

  List<String> titles = ["Telegram", "Звонки", "Контакты"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[currentIndex]),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      drawer: AppDrawer(
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: "Чаты",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone_outlined),
            activeIcon: Icon(Icons.phone),
            label: "Звонки",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Контакты",
          ),
        ],
      ),
    );
  }
}