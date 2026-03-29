import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/l10n.dart';
import '../../core/widgets/premium_card.dart';
import '../../core/widgets/screen_section_label.dart';
import '../../providers/notification_provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NotificationProvider>();
    final list = provider.notifications;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.notifications)),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                for (final section in [
                  context.l10n.today,
                  context.l10n.thisWeek,
                  context.l10n.earlier,
                ]) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 4),
                    child: ScreenSectionLabel(section),
                  ),
                  ...list.where((e) => e.section == section).map(
                        (n) => PremiumCard(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 4,
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            leading: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEAF6FF),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                n.type == 'security'
                                    ? Icons.shield_outlined
                                    : Icons.notifications_outlined,
                                color: AppColors.primary,
                              ),
                            ),
                            title: Text(
                              n.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                n.body,
                                style: const TextStyle(
                                  fontSize: 12,
                                  height: 1.3,
                                ),
                              ),
                            ),
                            trailing: n.isNew
                                ? const Icon(
                                    Icons.circle,
                                    size: 10,
                                    color: AppColors.primary,
                                  )
                                : null,
                          ),
                        ),
                      ),
                ],
              ],
            ),
    );
  }
}
