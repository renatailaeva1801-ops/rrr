import 'package:flutter/material.dart';
import 'detailScreen.dart';


class CatalogItem {
  final IconData icon;
  final String title;
  final String description;

  const CatalogItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}


class CatalogScreen extends StatelessWidget {
  CatalogScreen({super.key});

  
  final List<CatalogItem> items = List.generate(
    10,
    (index) => CatalogItem(
      icon: Icons.widgets_outlined,
      title: 'Item ${index + 1}',
      description: 'Короткое описание для элемента №${index + 1}',
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Каталог'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                child: Icon(item.icon),
              ),
              title: Text(
                item.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item.description),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
               
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(item: item),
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