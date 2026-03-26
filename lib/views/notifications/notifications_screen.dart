import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/notification_provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final list = context.watch<NotificationProvider>().notifications;
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView(
        children: [
          for (final section in ['Today', 'This Week', 'Earlier']) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                section.toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            ...list
                .where((e) => e.section == section)
                .map(
                  (n) => ListTile(
                    leading: CircleAvatar(
                      child: Icon(
                        n.type == 'security'
                            ? Icons.shield
                            : Icons.notifications,
                      ),
                    ),
                    title: Text(n.title),
                    subtitle: Text(n.body),
                    trailing: n.isNew
                        ? const Icon(Icons.circle, size: 10, color: Colors.blue)
                        : null,
                  ),
                ),
          ],
        ],
      ),
    );
  }
}
