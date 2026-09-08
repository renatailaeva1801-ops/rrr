import 'package:flutter/material.dart';
import 'package:flutter_lesson_2/lesson%20_5.dart/productDatailPage.dart';

class MarketApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProduktListPage(),
    );
  }
}

class ProduktListPage extends StatelessWidget {
  final List<Map<String, String>> products = List.generate(
    20,
    (i) => {
      "title": "Товар ${i + 1}",
      "desc": "Описание товара ${i + 1}",
      "image": "https://picsum.photos/seed/item$i/200/140",
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("список товаров"),
        centerTitle: true,
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];
          return Card(
            child: ListTile(
              leading: Image.network(
                item["image"]!,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
              title: Text(item["title"]!, style: TextStyle()),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDatailPage(
                      title: item["title"]!,
                      desc: item["desc"]!,
                      imageUrl: item["image"]!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
