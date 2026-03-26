import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/utils/helpers.dart';
import '../../core/widgets/property_card.dart';
import '../../models/property_model.dart';
import '../../providers/property_provider.dart';

class PropertyDetailsScreen extends StatelessWidget {
  final PropertyModel? property;
  const PropertyDetailsScreen({super.key, this.property});

  @override
  Widget build(BuildContext context) {
    final p = property ?? context.read<PropertyProvider>().properties.first;
    final similar = context
        .watch<PropertyProvider>()
        .properties
        .where((e) => e.id != p.id)
        .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: CarouselSlider(
                options: CarouselOptions(height: 280, viewportFraction: 1),
                items: p.gallery
                    .map(
                      (url) => Image.network(
                        url,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(p.location),
                  const SizedBox(height: 8),
                  Text(
                    formatPrice(p.price, rent: p.purpose == 'Rent'),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${p.bedrooms} Beds'),
                      Text('${p.bathrooms} Baths'),
                      Text('${p.area.toStringAsFixed(0)} sq.ft'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      RatingBarIndicator(
                        rating: p.rating,
                        itemSize: 20,
                        itemBuilder: (_, __) =>
                            const Icon(Icons.star, color: Colors.amber),
                      ),
                      Text('  ${p.rating}'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Property Description',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(p.description),
                  const SizedBox(height: 16),
                  const Text(
                    'Listed By',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(p.owner.avatarUrl),
                    ),
                    title: Text(p.owner.name),
                    subtitle: Text(p.owner.role),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Similar Properties',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  ...similar.take(2).map((e) => PropertyCard(property: e)),
                  const SizedBox(height: 90),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => launchUrl(Uri.parse('tel:+123456789')),
                icon: const Icon(Icons.call),
                label: const Text('Call Agent'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () =>
                    launchUrl(Uri.parse('https://wa.me/123456789')),
                icon: const Icon(Icons.message),
                label: const Text('WhatsApp'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
