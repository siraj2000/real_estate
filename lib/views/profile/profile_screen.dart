import 'package:flutter/material.dart';
import '../../services/mock_data_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CircleAvatar(
            radius: 44,
            backgroundImage: NetworkImage(user.avatarUrl),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              user.name,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 4),
          const Center(child: Text('Verified Property Owner')),
          const SizedBox(height: 14),
          Center(
            child: SizedBox(
              width: 180,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Edit Account'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  Column(
                    children: [
                      Text('08', style: TextStyle(fontWeight: FontWeight.w700)),
                      Text('Properties'),
                    ],
                  ),
                  Column(
                    children: [
                      Text('24', style: TextStyle(fontWeight: FontWeight.w700)),
                      Text('Favorites'),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        '4.9',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      Text('Rating'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...const [
            'My Listings',
            'Favorites & Saved',
            'Payment Methods',
            'Notifications',
            'Discovery Range',
            'Help & Center',
            'About Propify',
          ].map(
            (e) => Card(
              child: ListTile(
                title: Text(e),
                trailing: Icon(Icons.chevron_right),
              ),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.logout, color: Colors.red),
            label: const Text('Sign Out', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
