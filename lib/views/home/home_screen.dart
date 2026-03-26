import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/bottom_nav_bar.dart';
import '../../core/widgets/property_card.dart';
import '../../core/widgets/section_header.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/property_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();
    final provider = context.watch<PropertyProvider>();
    final featured = provider.featured.isEmpty ? null : provider.featured.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Propify'),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.notifications),
            icon: const Icon(Icons.notifications_none),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.chat),
            icon: const Icon(Icons.chat_bubble_outline),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: nav.index,
        onTap: (index) {
          nav.setIndex(index);
          if (index == 1) Navigator.pushNamed(context, AppRoutes.search);
          if (index == 2) Navigator.pushNamed(context, AppRoutes.addProperty);
          if (index == 3) Navigator.pushNamed(context, AppRoutes.favorites);
          if (index == 4) Navigator.pushNamed(context, AppRoutes.profile);
        },
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            readOnly: true,
            onTap: () => Navigator.pushNamed(context, AppRoutes.search),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search by city, neighborhood...',
            ),
          ),
          const SizedBox(height: 14),
          if (featured != null)
            Container(
              height: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: CachedNetworkImageProvider(featured.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.6),
                      Colors.transparent,
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      'Exclusive Deal',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      featured.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 20,
            children: const [
              Chip(label: Text('Buy')),
              Chip(label: Text('Rent')),
              Chip(label: Text('Furnished')),
              Chip(label: Text('Land')),
            ],
          ),
          const SizedBox(height: 14),
          SectionHeader(
            title: 'Latest Listings',
            actionText: 'See All',
            onTap: () => Navigator.pushNamed(context, AppRoutes.search),
          ),
          const SizedBox(height: 10),
          ...provider.properties
              .take(3)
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
              ),
          const SizedBox(height: 6),
          SectionHeader(
            title: 'Featured for You',
            actionText: 'Map View',
            onTap: () => Navigator.pushNamed(context, AppRoutes.map),
          ),
          const SizedBox(height: 10),
          ...provider.featured.map(
            (p) => PropertyCard(
              property: p,
              onTap: () =>
                  Navigator.pushNamed(context, AppRoutes.details, arguments: p),
              onFavorite: () => provider.toggleFavorite(p.id),
            ),
          ),
        ],
      ),
    );
  }
}
