import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ProfileSectionTitle extends StatelessWidget {
  final String text;
  const ProfileSectionTitle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: Colors.black45,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

/// One white card with three stats and vertical dividers (premium strip).
class ProfileStatsStrip extends StatelessWidget {
  final String propertiesValue;
  final String favoritesValue;
  final String ratingValue;
  final String propertiesLabel;
  final String favoritesLabel;
  final String ratingLabel;

  const ProfileStatsStrip({
    super.key,
    required this.propertiesValue,
    required this.favoritesValue,
    required this.ratingValue,
    required this.propertiesLabel,
    required this.favoritesLabel,
    required this.ratingLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _cell(
              Icons.home_outlined,
              const Color(0xFFEAF3FF),
              AppColors.primary,
              propertiesValue,
              propertiesLabel,
            ),
          ),
          _divider(),
          Expanded(
            child: _cell(
              Icons.favorite_border_rounded,
              const Color(0xFFFFEEF5),
              const Color(0xFFFF5AA5),
              favoritesValue,
              favoritesLabel,
            ),
          ),
          _divider(),
          Expanded(
            child: _cell(
              Icons.star_border_rounded,
              const Color(0xFFFFF6E7),
              const Color(0xFFF4B63F),
              ratingValue,
              ratingLabel,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(width: 1, height: 44, color: AppColors.border);

  Widget _cell(
    IconData icon,
    Color bg,
    Color iconColor,
    String value,
    String label,
  ) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Icon(icon, size: 18, color: iconColor),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 17,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.black54,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class ProfileMenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const ProfileMenuCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF6FF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, size: 20, color: AppColors.primary),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  trailing ??
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: Colors.black38,
                      ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
