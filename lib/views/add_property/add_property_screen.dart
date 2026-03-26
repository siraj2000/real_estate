import 'package:flutter/material.dart';

class AddPropertyScreen extends StatelessWidget {
  const AddPropertyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget sectionTitle(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 14),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Create Listing')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          sectionTitle('Basic Information'),
          const TextField(
            decoration: InputDecoration(labelText: 'Property Title'),
          ),
          const SizedBox(height: 10),
          const TextField(decoration: InputDecoration(labelText: 'Price')),
          sectionTitle('Location Details'),
          const TextField(
            decoration: InputDecoration(labelText: 'City / Area'),
          ),
          const SizedBox(height: 10),
          const TextField(
            decoration: InputDecoration(labelText: 'Street Address'),
          ),
          sectionTitle('Detailed Specs'),
          const TextField(
            decoration: InputDecoration(labelText: 'Area (sq.ft)'),
          ),
          const SizedBox(height: 10),
          const TextField(decoration: InputDecoration(labelText: 'Bedrooms')),
          const SizedBox(height: 10),
          const TextField(decoration: InputDecoration(labelText: 'Bathrooms')),
          sectionTitle('Description'),
          const TextField(
            maxLines: 4,
            decoration: InputDecoration(labelText: 'Describe your property'),
          ),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Property draft saved')),
            ),
            child: const Text('Publish Property'),
          ),
        ],
      ),
    );
  }
}
