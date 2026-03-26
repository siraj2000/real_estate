import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/property_card.dart';
import '../../providers/property_provider.dart';

class MyPropertiesScreen extends StatelessWidget {
  const MyPropertiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final properties = context.watch<PropertyProvider>().properties;
    return Scaffold(
      appBar: AppBar(title: const Text('My Properties')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  Column(
                    children: [
                      Text('Total Value', style: TextStyle(fontSize: 12)),
                      Text(
                        '\$3.17M',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text('Active', style: TextStyle(fontSize: 12)),
                      Text(
                        '2 Units',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text('Sold', style: TextStyle(fontSize: 12)),
                      Text(
                        '1 Unit',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          ...properties.map(
            (p) => Card(
              child: Column(
                children: [
                  PropertyCard(property: p),
                  const Divider(height: 0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        TextButton(onPressed: null, child: Text('View')),
                        TextButton(onPressed: null, child: Text('Edit')),
                        TextButton(onPressed: null, child: Text('Promote')),
                        TextButton(
                          onPressed: null,
                          child: Text(
                            'Delete',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
