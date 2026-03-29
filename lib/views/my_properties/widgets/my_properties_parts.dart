import 'dart:io';

import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class MySummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final bool highlight;

  const MySummaryCard({
    super.key,
    required this.title,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: highlight ? const Color(0xFFEFF7FF) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 10,
              color: highlight ? AppColors.primary : Colors.black54,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 21),
          ),
        ],
      ),
    );
  }
}

class MyActionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const MyActionItem({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 11, color: color)),
        ],
      ),
    );
  }
}

class MyPropertyThumb extends StatelessWidget {
  final String path;

  const MyPropertyThumb({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    if (path.startsWith('http')) {
      return Image.network(path, width: 120, height: 90, fit: BoxFit.cover);
    }
    return Image.file(
      File(path),
      width: 120,
      height: 90,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
        width: 120,
        height: 90,
        color: Colors.grey.shade200,
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined, size: 18),
      ),
    );
  }
}
