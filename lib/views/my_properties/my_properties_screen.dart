import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/helpers.dart';
import '../../core/utils/l10n.dart';
import '../../core/widgets/bottom_nav_bar.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/property_provider.dart';
import '../../services/mock_data_service.dart';
import 'widgets/my_properties_parts.dart';

class MyPropertiesScreen extends StatefulWidget {
  const MyPropertiesScreen({super.key});

  @override
  State<MyPropertiesScreen> createState() => _MyPropertiesScreenState();
}

class _MyPropertiesScreenState extends State<MyPropertiesScreen> {
  final Set<String> _deletedIds = {};
  final Set<String> _promotedIds = {};
  String _statusFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final source = context.watch<PropertyProvider>().properties;
    final properties = source
        .where((p) => !_deletedIds.contains(p.id))
        .where(
          (p) => _statusFilter == 'all' || _statusKey(p.id) == _statusFilter,
        )
        .toList();
    final user = MockDataService.currentUser;
    final nav = context.watch<NavigationProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.myProperties),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.addProperty),
            icon: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 4,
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
          if (index == 3) {
            Navigator.pushReplacementNamed(context, AppRoutes.favorites);
          }
        },
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.border,
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: user.avatarUrl,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.verified_outlined,
                          size: 14,
                          color: AppColors.success,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          context.l10n.verifiedOwner,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '• ${properties.length} ${context.l10n.listingsTotal}',
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: MySummaryCard(
                      title: context.l10n.totalValue.toUpperCase(),
                      value: '\$3.17M',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: MySummaryCard(
                      title: context.l10n.active.toUpperCase(),
                      value: '2 ${context.l10n.units}',
                      highlight: true,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: MySummaryCard(
                      title: context.l10n.sold.toUpperCase(),
                      value: '1 ${context.l10n.unit}',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                context.l10n.yourListings,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: _showStatusFilterSheet,
                child: Text(context.l10n.filterResults),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...properties.map(
            (p) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: MyPropertyThumb(path: p.imageUrl),
                            ),
                            Positioned(
                              left: 6,
                              top: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: _statusColor(p.id),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  _statusLabel(context, p.id),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.type.toUpperCase(),
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                p.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_outlined,
                                    size: 14,
                                    color: Colors.black54,
                                  ),
                                  const SizedBox(width: 3),
                                  Expanded(
                                    child: Text(
                                      p.location,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.black54,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                formatPrice(p.price, rent: p.purpose == 'Rent'),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 30,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        MyActionItem(
                          icon: Icons.visibility_outlined,
                          label: context.l10n.view,
                          color: Colors.black54,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.details,
                            arguments: p,
                          ),
                        ),
                        MyActionItem(
                          icon: Icons.edit_outlined,
                          label: context.l10n.edit,
                          color: Colors.black54,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.addProperty,
                          ),
                        ),
                        MyActionItem(
                          icon: Icons.trending_up_rounded,
                          label: _promotedIds.contains(p.id)
                              ? 'Promoted'
                              : context.l10n.promote,
                          color: AppColors.success,
                          onTap: () {
                            setState(() => _promotedIds.add(p.id));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${p.title} promoted')),
                            );
                          },
                        ),
                        MyActionItem(
                          icon: Icons.delete_outline_rounded,
                          label: context.l10n.delete,
                          color: Colors.redAccent,
                          onTap: () {
                            setState(() => _deletedIds.add(p.id));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${p.title} deleted')),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              context.l10n.showingManaged(properties.length),
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }

  void _showStatusFilterSheet() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _filterOption('all', 'All Listings'),
              _filterOption('active', 'Active'),
              _filterOption('pending', 'Pending'),
              _filterOption('sold', 'Sold'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterOption(String key, String label) {
    final selected = _statusFilter == key;
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      tileColor: selected ? AppColors.primary.withValues(alpha: 0.12) : null,
      title: Text(label),
      trailing: selected ? const Icon(Icons.check_rounded) : null,
      onTap: () {
        setState(() => _statusFilter = key);
        Navigator.pop(context);
      },
    );
  }

  String _statusKey(String id) {
    if (id.hashCode % 3 == 0) return 'sold';
    if (id.hashCode % 2 == 0) return 'pending';
    return 'active';
  }

  Color _statusColor(String id) {
    if (_statusKey(id) == 'sold') return AppColors.success;
    if (_statusKey(id) == 'pending') return const Color(0xFF9AA3AF);
    return const Color(0xFF3B82F6);
  }

  String _statusLabel(BuildContext context, String id) {
    if (_statusKey(id) == 'sold') return context.l10n.sold;
    if (_statusKey(id) == 'pending') return context.l10n.pending;
    return context.l10n.active;
  }
}
