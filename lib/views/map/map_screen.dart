import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/l10n.dart';
import '../../core/widgets/premium_card.dart';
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
            child: PremiumCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              radius: 18,
              child: TextField(
                decoration: InputDecoration(
                  hintText: context.l10n.searchHint,
                  filled: true,
                  fillColor: const Color(0xFFF1F4F8),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  prefixIcon: const Icon(Icons.search, color: Colors.black45),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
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
            child: PremiumCard(
              margin: EdgeInsets.zero,
              padding: EdgeInsets.zero,
              radius: 18,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: property.imageUrl,
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => Container(
                      width: 72,
                      height: 72,
                      color: AppColors.border,
                      child: const Icon(Icons.home_outlined),
                    ),
                  ),
                ),
                title: Text(
                  property.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(property.location),
                trailing: TextButton(
                  onPressed: () => Navigator.pushNamed(
                    context,
                    AppRoutes.details,
                    arguments: property,
                  ),
                  child: Text(context.l10n.details),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
