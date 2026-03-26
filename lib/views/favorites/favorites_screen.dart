import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/property_card.dart';
import '../../providers/property_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<PropertyProvider>().favorites;
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favorites.isEmpty
          ? const EmptyState(
              title: 'No favorites yet',
              subtitle: 'Properties you save will show up here.',
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: favorites
                  .map(
                    (p) => PropertyCard(
                      property: p,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.details,
                        arguments: p,
                      ),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}
