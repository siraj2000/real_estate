import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/utils/l10n.dart';
import '../../core/widgets/bottom_nav_bar.dart';
import '../../providers/locale_provider.dart';
import '../../providers/navigation_provider.dart';
import '../../services/mock_data_service.dart';
import 'widgets/profile_parts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const _headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2EA8EC), Color(0xFF5BC0F8)],
  );

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.currentUser;
    final localeProvider = context.watch<LocaleProvider>();
    final nav = context.watch<NavigationProvider>();
    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: AppColors.background,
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
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                Container(
                  width: double.infinity,
                  height: 168,
                  decoration: const BoxDecoration(
                    gradient: _headerGradient,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(28),
                    ),
                  ),
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
                      child: Row(
                        children: [
                          if (canPop)
                            SizedBox(
                              width: 48,
                              child: IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            )
                          else
                            const SizedBox(width: 48),
                          Expanded(
                            child: Text(
                              context.l10n.myProfile,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 48,
                            child: IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.home,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 108,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.12),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 46,
                            backgroundColor: AppColors.border,
                            child: CircleAvatar(
                              radius: 44,
                              backgroundColor: Colors.white,
                              child: ClipOval(
                                child: CachedNetworkImage(
                                  imageUrl: user.avatarUrl,
                                  width: 88,
                                  height: 88,
                                  fit: BoxFit.cover,
                                  placeholder: (_, __) => const SizedBox(
                                    width: 88,
                                    height: 88,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  ),
                                  errorWidget: (_, __, ___) => const Icon(
                                    Icons.person_rounded,
                                    size: 40,
                                    color: Colors.black26,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 4,
                          bottom: 4,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.15),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.edit_rounded,
                              size: 15,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 58, 16, 8),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  user.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.verified_rounded,
                      size: 16,
                      color: AppColors.success,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      context.l10n.verifiedPropertyOwner,
                      style: const TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      context.l10n.editAccount,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                ProfileStatsStrip(
                  propertiesValue: '08',
                  favoritesValue: '24',
                  ratingValue: '4.9',
                  propertiesLabel: context.l10n.properties,
                  favoritesLabel: context.l10n.favorites,
                  ratingLabel: context.l10n.rating,
                ),
                const SizedBox(height: 22),
                ProfileSectionTitle(text: context.l10n.myRealEstate),
                ProfileMenuCard(
                  icon: Icons.home_work_outlined,
                  title: context.l10n.myListings,
                  subtitle: context.l10n.manageActiveProperties,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.myProperties),
                  trailing: Container(
                    width: 22,
                    height: 22,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF4D67),
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      '2',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                ProfileMenuCard(
                  icon: Icons.favorite_border_rounded,
                  title: context.l10n.favoritesSaved,
                  subtitle: context.l10n.reviewSavedItems,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.favorites),
                ),
                ProfileMenuCard(
                  icon: Icons.credit_card_outlined,
                  title: context.l10n.paymentMethods,
                  subtitle: 'Visa •••• 4242',
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.placeholder,
                    arguments: {
                      'title': context.l10n.paymentMethods,
                      'subtitle': context.l10n.paymentMethodsSubtitle,
                    },
                  ),
                ),
                const SizedBox(height: 8),
                ProfileSectionTitle(text: context.l10n.appPreferences),
                ProfileMenuCard(
                  icon: Icons.notifications_none_rounded,
                  title: context.l10n.notifications,
                  subtitle: context.l10n.notificationSubtitle,
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.notifications),
                ),
                ProfileMenuCard(
                  icon: Icons.place_outlined,
                  title: context.l10n.discoveryRange,
                  subtitle: context.l10n.discoveryRangeSubtitle,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.map),
                ),
                ProfileMenuCard(
                  icon: Icons.language_outlined,
                  title: context.l10n.language,
                  subtitle:
                      (localeProvider.locale?.languageCode ?? 'en') == 'ar'
                      ? context.l10n.arabic
                      : context.l10n.english,
                  onTap: () async {
                    final current = localeProvider.locale?.languageCode ?? 'en';
                    if (current == 'ar') {
                      await localeProvider.setEnglish();
                    } else {
                      await localeProvider.setArabic();
                    }
                  },
                ),
                const SizedBox(height: 8),
                ProfileSectionTitle(text: context.l10n.support),
                ProfileMenuCard(
                  icon: Icons.help_outline_rounded,
                  title: context.l10n.helpCenter,
                  subtitle: context.l10n.helpCenterSubtitle,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.chat),
                ),
                ProfileMenuCard(
                  icon: Icons.info_outline_rounded,
                  title: context.l10n.aboutPropify,
                  subtitle: 'Version 2.4.0 (Build 1204)',
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.placeholder,
                    arguments: {
                      'title': context.l10n.aboutPropify,
                      'subtitle': context.l10n.aboutSubtitle,
                    },
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFF7D6D6)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withValues(alpha: 0.06),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    leading: Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF0F0),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.logout_rounded,
                        color: Colors.redAccent,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      context.l10n.signOut,
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    onTap: () {},
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    context.l10n.copyrightLine,
                    style: const TextStyle(fontSize: 11, color: Colors.black38),
                  ),
                ),
                const SizedBox(height: 24),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
