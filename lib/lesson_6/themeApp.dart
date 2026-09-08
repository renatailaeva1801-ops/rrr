import 'package:flutter/material.dart';

class ThemeApp extends StatefulWidget {
  ThemeApp({super.key});

  @override
  State<ThemeApp> createState() => ThemeAppState();
}

class ThemeAppState extends State<ThemeApp> {

  ThemeMode themeMode = ThemeMode.light;

  void toggleTheme(){
    setState(() {
      themeMode = themeMode == ThemeMode.light ? ThemeMode.dark :
      ThemeMode.light;
    });

    
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Theme Practice",
      themeMode: themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color.fromARGB(255, 251, 252, 249),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 98, 150, 241),
          ),
          floatingActionButtonTheme: FloatingActionButtonThemeData(
            backgroundColor: Colors.blueAccent,
          ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.purple,
        )
      ),
      home: HomePage(
        onToggleTheme: toggleTheme,
         themeMode: themeMode) ,
      );
    

  }
}

class HomePage extends StatelessWidget{

  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode

    });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("пример ThemeData и ThemeMode"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onToggleTheme,
        child: Icon(themeMode == ThemeMode.light ? Icons.dark_mode :
        Icons.light_mode),
        ),
        body: Center(
          child: Text(themeMode == ThemeMode.light ? "светлая тема" :
           "темная тема", style: TextStyle(fontSize: 24),
           ),
        ),
    );
  }

    
}