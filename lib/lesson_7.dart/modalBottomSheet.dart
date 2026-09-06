import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ModalBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    theme: ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.blue,
      scaffoldBackgroundColor: Colors.grey.shade100,
    ),
    home: HomePage(),

   );
  }

}

class HomePage extends StatelessWidget{
  void showBottomShet(BuildContext context){
    showModalBottomSheet(context: context,
    shape:  RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(16)
      ),

    ), 
    isDismissible: true,
    builder: (context){
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          SizedBox(height: 16),
          bottomItem(context, 
          icon: Icons.group_add,
           text: "добавить группу "
           ),
           bottomItem(context, 
          icon: Icons.lock,
           text: "секрктный чат "
           ),
           bottomItem(context, 
          icon: Icons.qr_code,
           text: "скопировать кр "
           ),
           SizedBox(height: 15,),
        ],
      );
    });
  }

  Widget bottomItem(BuildContext context,{
    required IconData icon,
    required String text
  }){
    return ListTile(
      leading: Icon(icon, size: 24 ),
      title: Text(text, style: TextStyle(fontSize:16),
      ),
      onTap: (){
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(" $text выбранно "),
          duration: Duration(seconds: 3),

        ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      title: Text("телеграмм") ,
       backgroundColor: Colors.blue,    

    ),
    floatingActionButton: FloatingActionButton(
      onPressed: () => showBottomShet(context),
      child: Icon(Icons.add),
      ),
      body:  Center(
        child: Text("список чатов", style: TextStyle(fontSize: 24),),
      ),

   );
  }
}