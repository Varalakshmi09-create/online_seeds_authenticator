import 'package:flutter/material.dart';

void main() {
  runApp(const SeedApp());
}

class SeedApp extends StatelessWidget {
  const SeedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Online Seeds Catalog',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const SeedListPage(),
    );
  }
}

class SeedListPage extends StatefulWidget {
  const SeedListPage({super.key});

  @override
  State<SeedListPage> createState() => _SeedListPageState();
}

class _SeedListPageState extends State<SeedListPage> {
  final List<Map<String, String>> seeds = [
    {'name': 'Sunflower', 'type': 'Flower', 'price': '
4.99'},
    {'name': 'Tomato', 'type': 'Vegetable', 'price': '
3.49'},
    {'name': 'Basil', 'type': 'Herb', 'price': '
2.79'},
    {'name': 'Pumpkin', 'type': 'Vegetable', 'price': '
5.99'},
    {'name': 'Lavender', 'type': 'Flower', 'price': '
6.49'},
  ];
  String query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = seeds.where((seed) {
      final name = seed['name']!.toLowerCase();
      final type = seed['type']!.toLowerCase();
      return name.contains(query.toLowerCase()) || type.contains(query.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Seed Catalog'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Search seeds',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final seed = filtered[index];
                  return Card(
                    child: ListTile(
                      title: Text(seed['name']!),
                      subtitle: Text('${seed['type']} • ${seed['price']}'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
