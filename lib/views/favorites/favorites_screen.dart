import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/l10n.dart';
import '../../core/widgets/bottom_nav_bar.dart';
import '../../core/widgets/empty_state.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/property_provider.dart';
import 'widgets/favorite_cards.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  bool isGrid = false;

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();
    final favorites = context.watch<PropertyProvider>().favorites;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.favorites),
        actions: [TextButton(onPressed: () {}, child: Text(context.l10n.edit))],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 3,
        onTap: (index) {
          nav.setIndex(index);
          if (index == 0) {
            Navigator.pushReplacementNamed(context, AppRoutes.home);
          }
          if (index == 1) {
            Navigator.pushReplacementNamed(context, AppRoutes.search);
          }
          if (index == 2) {
            Navigator.pushReplacementNamed(context, AppRoutes.addProperty);
          }
          if (index == 4) {
            Navigator.pushReplacementNamed(context, AppRoutes.profile);
          }
        },
      ),
      body: favorites.isEmpty
          ? EmptyState(
              title: context.l10n.noFavoritesYet,
              subtitle: context.l10n.favoritesEmptySubtitle,
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
              children: [
                Row(
                  children: [
                    Text(
                      '${favorites.length} ${context.l10n.savedProperties}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const Spacer(),
                    _viewIcon(
                      icon: Icons.view_list_rounded,
                      selected: !isGrid,
                      onTap: () => setState(() => isGrid = false),
                    ),
                    const SizedBox(width: 8),
                    _viewIcon(
                      icon: Icons.grid_view_rounded,
                      selected: isGrid,
                      onTap: () => setState(() => isGrid = true),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (!isGrid)
                  ...favorites.map(
                    (p) => FavoriteListCard(
                      property: p,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.details,
                        arguments: p,
                      ),
                    ),
                  )
                else
                  GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: favorites.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.72,
                        ),
                    itemBuilder: (_, i) => FavoriteGridCard(
                      property: favorites[i],
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.details,
                        arguments: favorites[i],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _viewIcon({
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.15)
              : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(
          icon,
          size: 17,
          color: selected ? AppColors.primary : Colors.black54,
        ),
      ),
    );
  }
}
