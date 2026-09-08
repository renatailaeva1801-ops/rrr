import 'package:flutter/material.dart';
import 'package:flutter_lesson_2/lesson%20_5.dart/paymentConfirmation.dart';

class OrderPage extends StatelessWidget {
  final String productTitle;

  OrderPage({required this.productTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("заказ и оплата")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "ваш заказ:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(productTitle),
            SizedBox(height: 24),
            Text(
              "способы оплаты",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),

            ListTile(
              leading: Icon(Icons.credit_score),
              title: Text("банковская карта"),
            ),
            ListTile(
              leading: Icon(Icons.account_balance_wallet_outlined),
              title: Text("электронный кошелек"),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context,
                  MaterialPageRoute(builder: (_) => PaymentConfirmation(
                    productTitle2: productTitle, ),),);
                },
                child: Text("Оплатить"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
