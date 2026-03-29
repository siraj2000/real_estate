import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../models/property_model.dart';
import '../utils/helpers.dart';
import 'premium_card.dart';
import 'property_tag.dart';

class PropertyCard extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;
  final bool compact;
  /// Tighter bottom spacing when shown in a grid.
  final bool dense;
  const PropertyCard({
    super.key,
    required this.property,
    this.onTap,
    this.onFavorite,
    this.compact = false,
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    return PremiumCard(
      radius: 18,
      margin: dense ? EdgeInsets.zero : const EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.zero,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(compact ? 10 : 12),
            child: Row(
              children: [
                Stack(
                  children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: _propertyImage(
                      property.imageUrl,
                      width: compact ? 105 : 120,
                      height: compact ? 86 : 96,
                    ),
                  ),
                  Positioned(
                    left: 8,
                    top: 8,
                    child: PropertyTag(
                      label: property.purpose == 'Rent' ? 'Rent' : 'Sale',
                    ),
                  ),
                  Positioned(
                    right: 6,
                    top: 4,
                    child: IconButton(
                      onPressed: onFavorite,
                      icon: Icon(
                        property.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: property.isFavorite
                            ? Colors.redAccent
                            : Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        property.type.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        property.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        property.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        formatPrice(
                          property.price,
                          rent: property.purpose == 'Rent',
                        ),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _propertyImage(
    String path, {
    required double width,
    required double height,
  }) {
    if (path.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: path,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
    }

    return Image.file(
      File(path),
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
        width: width,
        height: height,
        color: const Color(0xFFF3F6FA),
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined, size: 18),
      ),
    );
  }
}
