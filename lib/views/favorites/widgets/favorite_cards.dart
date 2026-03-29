import 'dart:io';

import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/l10n.dart';
import '../../../models/property_model.dart';

class FavoriteListCard extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback onTap;

  const FavoriteListCard({
    super.key,
    required this.property,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final secondaryTag = property.isFeatured
        ? context.l10n.newConstruction
        : context.l10n.popular;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: propertyImage(
                  property.imageUrl,
                  height: 150,
                  width: double.infinity,
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Row(
                  children: [
                    _tag(
                      context,
                      property.purpose == 'Rent'
                          ? context.l10n.rent
                          : context.l10n.forSale,
                      AppColors.primary,
                    ),
                    const SizedBox(width: 6),
                    _tag(context, secondaryTag, const Color(0xFF20C997)),
                  ],
                ),
              ),
              Positioned(
                left: 10,
                bottom: 10,
                child: Text(
                  formatPrice(property.price, rent: property.purpose == 'Rent'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  property.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.black54,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        property.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _spec(
                      context,
                      Icons.bed_outlined,
                      '${property.bedrooms} ${context.l10n.bedrooms}',
                    ),
                    const SizedBox(width: 14),
                    _spec(
                      context,
                      Icons.bathtub_outlined,
                      '${property.bathrooms} ${context.l10n.bathrooms}',
                    ),
                    const SizedBox(width: 14),
                    _spec(
                      context,
                      Icons.square_foot_outlined,
                      '${property.area.toStringAsFixed(0)} ${context.l10n.sqft}',
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: onTap,
                  child: Text(context.l10n.viewDetails),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tag(BuildContext context, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 11,
        ),
      ),
    );
  }

  Widget _spec(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 15, color: AppColors.primary),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}

class FavoriteGridCard extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback onTap;

  const FavoriteGridCard({
    super.key,
    required this.property,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(14),
                ),
                child: propertyImage(
                  property.imageUrl,
                  height: 90,
                  width: double.infinity,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  property.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget propertyImage(
  String path, {
  required double height,
  required double width,
}) {
  if (path.startsWith('http')) {
    return Image.network(path, height: height, width: width, fit: BoxFit.cover);
  }
  return Image.file(
    File(path),
    height: height,
    width: width,
    fit: BoxFit.cover,
    errorBuilder: (_, _, _) => Container(
      height: height,
      width: width,
      color: const Color(0xFFF3F6FA),
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported_outlined, size: 18),
    ),
  );
}
