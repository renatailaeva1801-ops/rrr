import 'package:flutter/material.dart';
import 'package:flutter_lesson_2/lesson_7.dart/resultPage.dart';

class RegistrationApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: RegistrationPage(),
  );
  }

}

class RegistrationPage extends StatefulWidget{
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => RegistrationPageState();
   
  
}

class RegistrationPageState extends State<RegistrationPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final surnameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final loginController = TextEditingController();
  final passwordController = TextEditingController();

 @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    loginController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void submitForm(){
    if(formKey.currentState!.validate()){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("успешно зарегестрирован!")),
      );
      Navigator.push(context, 
      MaterialPageRoute(builder: (_)=> ResultPage(
        name: nameController.text)
        ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("регистрация"),
      ),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              buildTextFiled(
                controller: nameController,
                label: 'имя', 
                validator: (value ){
                  if(value == null || value.isEmpty){
                    return "введите имя";
                  }
                  if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)){
                    return "только буквы";
                  }
                  return null;
                },
                ),

              buildTextFiled(
                controller: surnameController,
                label: 'фамилия', 
                validator: (value ){
                  if(value == null || value.isEmpty){
                    return "введите имя";
                  }
                  if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)){
                    return "только буквы";
                  }
                  return null;
                },
                ),

              buildTextFiled(
                controller: phoneController,
                label: 'телефон', 
                keyboardType: TextInputType.phone,
                hint: "+996",
                validator: (value ){
                  if(value == null || value.isEmpty){
                    return "введите номер телефона";
                  }
                  if (!RegExp(r'^\+?[0-9]+$').hasMatch(value)){
                    return "только цифры и + ";
                  }
                  return null;
                },
                ),

              buildTextFiled(
                controller: emailController,
                label: 'email', 
                keyboardType: TextInputType.emailAddress,
               
                validator: (value){
                  if(value == null || value.isEmpty){
                    return "введите email";
                  }
                  if (!value.contains("@")){
                    return "email должен содержать @";
                  }
                  return null;
                },
                ),
                SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: submitForm,
                     child: Text("зарегестрироваться ")),
                  
                  ),
            ],
          )),
      ),
    );
  }
  Widget buildTextFiled({
    required TextEditingController controller,
    required String label,
    String? hint,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
}){
  return Padding(padding: EdgeInsets.only(bottom: 16),
  child: TextFormField(
    controller: controller,
    obscureText: obscureText,
    keyboardType: keyboardType,
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      border: OutlineInputBorder(),

    ),
    validator: validator,
  ),
  );
}
}