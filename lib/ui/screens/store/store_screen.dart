import 'package:flutter/material.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <String>[
      'Football Boots (+Pace)',
      'Training Equipment (+Stamina)',
      'Energy Drinks (+Recovery)',
      'Luxury House (+Fame)',
      'Sports Car (+Popularity)',
      'Cosmetics (+Style)',
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Store')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: items
            .map(
              (item) => Card(
                child: ListTile(
                  title: Text(item),
                  subtitle: const Text('Buyable item system placeholder.'),
                  trailing: FilledButton(onPressed: () {}, child: const Text('Buy')),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
