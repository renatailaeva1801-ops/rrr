import 'package:flutter/material.dart';
import 'package:flutter_lesson_2/lesson%20_5.dart/orderPage.dart';

class ProductDatailPage extends StatelessWidget {
  final String title;
  final String desc;
  final String imageUrl;

  ProductDatailPage({
    required this.title,
    required this.desc,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(imageUrl, height: 200, fit: BoxFit.cover),

            SizedBox(height: 12),

            Text(desc),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderPage(productTitle: title),
                    ),
                  );
                },
                child: Text("купить"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
