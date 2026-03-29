import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/property_model.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/l10n.dart';
import '../../core/widgets/bottom_nav_bar.dart';
import '../../core/widgets/premium_card.dart';
import '../../core/widgets/property_card.dart';
import '../../core/widgets/section_header.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/property_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedFilter = 'buy';

  List<PropertyModel> _filterProperties(List<PropertyModel> items) {
    switch (selectedFilter) {
      case 'buy':
        return items.where((p) => p.purpose.toLowerCase() == 'sale').toList();
      case 'rent':
        return items.where((p) => p.purpose.toLowerCase() == 'rent').toList();
      case 'furnished':
        return items
            .where(
              (p) =>
                  p.type.toLowerCase().contains('apartment') ||
                  p.type.toLowerCase().contains('penthouse'),
            )
            .toList();
      case 'land':
        return items
            .where((p) => p.type.toLowerCase().contains('land'))
            .toList();
      default:
        return items;
    }
  }

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();
    final provider = context.watch<PropertyProvider>();
    final featured = provider.featured.isEmpty ? null : provider.featured.first;
    final filtered = _filterProperties(provider.properties);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.appName),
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
          PremiumCard(
            margin: const EdgeInsets.only(bottom: 4),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            radius: 18,
            child: TextField(
              readOnly: true,
              onTap: () => Navigator.pushNamed(context, AppRoutes.search),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFF1F4F8),
                prefixIcon: const Icon(Icons.search),
                hintText: context.l10n.searchHint,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 12,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          if (featured != null)
            Container(
              height: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
                image: DecorationImage(
                  image: _imageProvider(featured.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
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
                    Text(
                      context.l10n.exclusiveDeal,
                      style: const TextStyle(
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
            children: [
              ChoiceChip(
                label: Text(context.l10n.buy),
                selected: selectedFilter == 'buy',
                onSelected: (_) => setState(() => selectedFilter = 'buy'),
              ),
              ChoiceChip(
                label: Text(context.l10n.rent),
                selected: selectedFilter == 'rent',
                onSelected: (_) => setState(() => selectedFilter = 'rent'),
              ),
              ChoiceChip(
                label: Text(context.l10n.furnished),
                selected: selectedFilter == 'furnished',
                onSelected: (_) => setState(() => selectedFilter = 'furnished'),
              ),
              ChoiceChip(
                label: Text(context.l10n.land),
                selected: selectedFilter == 'land',
                onSelected: (_) => setState(() => selectedFilter = 'land'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SectionHeader(
            title: context.l10n.latestListings,
            actionText: context.l10n.seeAll,
            onTap: () => Navigator.pushNamed(context, AppRoutes.search),
          ),
          const SizedBox(height: 10),
          ...filtered.take(3).map(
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
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 8, bottom: 8),
              child: Center(child: Text('No properties in this category')),
            ),
          const SizedBox(height: 10),
          SectionHeader(
            title: context.l10n.featuredForYou,
            actionText: context.l10n.mapView,
            onTap: () => Navigator.pushNamed(context, AppRoutes.map),
          ),
          const SizedBox(height: 20),
          ...provider.featured.map(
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
        ],
      ),
    );
  }

  ImageProvider _imageProvider(String path) {
    if (path.startsWith('http')) {
      return CachedNetworkImageProvider(path);
    }
    return FileImage(File(path));
  }
}
