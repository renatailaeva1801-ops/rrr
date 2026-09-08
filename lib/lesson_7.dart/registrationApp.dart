import 'package:flutter/material.dart';
import 'package:flutter_lesson_2/lesson_7.dart/resultPage.dart';

class RegistrationApp extends StatelessWidget {
  const RegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegistrationPage(),
    );
  }
}

class RegistrationPage extends StatefulWidget {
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
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    loginController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void submitForm() {
   
    if (formKey.currentState!.validate()) {
     
      showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title:  Text("Подтверждение данных"),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Имя: ${nameController.text}"),
                  Text("Фамилия: ${surnameController.text}"),
                  Text("Телефон: ${phoneController.text}"),
                  Text("Email: ${emailController.text}"),
                  Text("Логин: ${loginController.text}"),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext); 
                },
                child:  Text("Отмена"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext); 

                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(content: Text("Успешно зарегистрирован!")),
                  );

                 
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ResultPage(
                        name: nameController.text,
                        surname: surnameController.text,
                        phone: phoneController.text,
                        email: emailController.text,
                        login: loginController.text,
                      ),
                    ),
                  );
                },
                child:  Text("Ок"),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Регистрация"),
      ),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
             
              buildTextField(
                controller: nameController,
                label: 'Имя',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Введите имя";
                  }
                  if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)) {
                    return "Только буквы";
                  }
                  return null;
                },
              ),

              
              buildTextField(
                controller: surnameController,
                label: 'Фамилия',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Введите фамилию";
                  }
                  if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)) {
                    return "Только буквы";
                  }
                  return null;
                },
              ),

              
              buildTextField(
                controller: phoneController,
                label: 'Телефон',
                keyboardType: TextInputType.phone,
                hint: "+996",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Введите номер телефона";
                  }
                  if (!RegExp(r'^\+?[0-9]+$').hasMatch(value)) {
                    return "Только цифры и +";
                  }
                  return null;
                },
              ),

              
              buildTextField(
                controller: emailController,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Введите email";
                  }
                  if (!value.contains("@")) {
                    return "Email должен содержать @";
                  }
                  return null;
                },
              ),

              
              buildTextField(
                controller: loginController,
                label: 'Логин',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Введите логин";
                  }
                  if (value.length < 4) {
                    return "Логин должен быть не короче 4 символов";
                  }
                  return null;
                },
              ),

             
              buildTextField(
                controller: passwordController,
                label: 'Пароль',
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Введите пароль";
                  }
                  if (value.length < 6) {
                    return "Пароль должен быть не менее 6 символов";
                  }
                  return null;
                },
              ),

             
              buildTextField(
                controller: confirmPasswordController,
                label: 'Повторите пароль',
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Повторите пароль";
                  }
                  if (value != passwordController.text) {
                    return "Пароли не совпадают";
                  }
                  return null;
                },
              ),

               SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: submitForm,
                  child:  Text("Зарегистрироваться"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return Padding(
      padding:  EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border:  OutlineInputBorder(),
        ),
        validator: validator,
      ),
    );
  }
}