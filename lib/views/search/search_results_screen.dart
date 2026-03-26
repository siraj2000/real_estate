import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../core/widgets/property_card.dart';
import '../../providers/property_provider.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  bool isGrid = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PropertyProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Results'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.filter),
            icon: const Icon(Icons.tune),
          ),
          IconButton(
            onPressed: () => setState(() => isGrid = !isGrid),
            icon: Icon(isGrid ? Icons.view_list : Icons.grid_view),
          ),
        ],
      ),
      body: isGrid
          ? GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: provider.properties.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.68,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (_, i) => PropertyCard(
                property: provider.properties[i],
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.details,
                  arguments: provider.properties[i],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(12),
              children: provider.properties
                  .map(
                    (p) => PropertyCard(
                      property: p,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.details,
                        arguments: p,
                      ),
                      onFavorite: () => provider.toggleFavorite(p.id),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}
