// import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';


// void main() => runApp(CallendarApp());

// class CallendarApp extends StatefulWidget{
//   const CallendarApp({super.key});

//   @override
//   State<CallendarApp> createState() => CallendarAppState();
  
// }

// class CallendarAppState extends State<CallendarApp>{

//   Locale locale = Locale("ru"); 

//   void toggleLanguage(){
//     setState(() {
//       locale = locale.languageCode == "ru" ? Locale("en") : Locale("ru");
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//    return MaterialApp(
//     locale: locale,
//     supportedLocales: [
//       Locale("ru"),
//       Locale("en"),
//     ],
//     localizationsDelegates: [GlobalMaterialLocalizations.delegate],
//     debugShowCheckedModeBanner: false,
//     theme: ThemeData(
//       useMaterial3: true,
//       colorSchemeSeed: Colors.blue
//     ),
//     home: ,
//    );
//   }

  
// }

// class CalendarPage extends StatefulWidget{
//   final VoidCallback onToggleLanguage;

//   const CalendarPage({super.key,
//   required this.onToggleLanguage});

//   @override
//   State<CalendarPage> createState() => CalendarPageState();
    
  

  
// }


// class CalendarPageState extends State<CalendarPage>{
//   DateTime _selectorDay = DateTime.now();
//   DateTime _focusedDay = DateTime.now();

//   final Map<DateTime, List<String>> events = {};

//   List<String> getEventsForDay(DateTime day){
//     final key = DateTime(day.year, day.month, day.day);
//     return events[key] ?? [];
//   }
//   void addEvent(){
//     final controller = TextEditingController();
//     showDialog(
//       context: context,
//     builder: (_) => AlertDialog(
//       title: Text('новое событие') ,
//       content: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           hintText: " название события"
//         ),
//       ),
//       actions: [
//         TextButton(onPressed: () => Navigator.pop,
        
//          child: Text("отмена")
//          ),
//          ElevatedButton(
//           onPressed: (){
//             if(controller.text.isNotEmpty){
//               final kay =  DateTime(
//                 _selectorDay.year,
//                 _selectorDay.month,
//                 _selectorDay.day
//               );
//               setState(() {
//                 events.putIfAbsent(key, () => []);
//                 events[kay]!.add(controller.text);
//               });
//             }
//             Navigator.pop(context);
//           }, 
//           child: child)
//       ],
//     ));
//   }
// }