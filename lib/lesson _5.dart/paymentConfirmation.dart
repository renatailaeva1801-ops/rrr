import 'package:flutter/material.dart';

class PaymentConfirmation extends StatelessWidget {
  final String productTitle2;

  PaymentConfirmation({required this.productTitle2});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("проверка платежа")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Icon(Icons.check_circle_outlined, color: Colors.green, size: 100),

              SizedBox(height: 10),

              Text(
                "Заказ успешно оформлен!",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),

              SizedBox(height: 15),

              Text(
                productTitle2,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 200),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  child: Text("Вернуться в каталог",
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.blue
                  ),),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
