import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/filter_provider.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FilterProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Filter')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Purpose', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['Sale', 'Rent']
                .map(
                  (e) => ChoiceChip(
                    label: Text(e),
                    selected: provider.filter.purpose == e,
                    onSelected: (_) => provider.setPurpose(e),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          const Text(
            'Property Type',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['Apartment', 'Villa', 'Land', 'Office']
                .map(
                  (e) => ChoiceChip(
                    label: Text(e),
                    selected: provider.filter.type == e,
                    onSelected: (_) => provider.setType(e),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          const Text('Bedrooms', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [1, 2, 3, 4, 5]
                .map(
                  (e) => ChoiceChip(
                    label: Text('$e'),
                    selected: provider.filter.bedrooms == e,
                    onSelected: (_) => provider.setBedrooms(e),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            value: provider.filter.furnished,
            onChanged: provider.setFurnished,
            title: const Text('Furnished Only'),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Apply Filters'),
          ),
        ],
      ),
    );
  }
}
