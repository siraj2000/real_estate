import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../core/widgets/property_tag.dart';
import '../../providers/property_provider.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final property = context.watch<PropertyProvider>().properties.first;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: CachedNetworkImage(
              imageUrl:
                  'https://images.unsplash.com/photo-1500382017468-9049fed747ef?w=1200',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 55,
            left: 16,
            right: 16,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search Los Angeles, CA',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const Positioned(
            top: 150,
            left: 110,
            child: PropertyTag(label: '\$850k'),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 20,
            child: Card(
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    imageUrl: property.imageUrl,
                    width: 75,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(property.title),
                subtitle: Text(property.location),
                trailing: TextButton(
                  onPressed: () => Navigator.pushNamed(
                    context,
                    AppRoutes.details,
                    arguments: property,
                  ),
                  child: const Text('Details'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
