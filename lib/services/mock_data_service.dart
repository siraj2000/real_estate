import '../models/message_model.dart';
import '../models/notification_model.dart';
import '../models/property_model.dart';
import '../models/user_model.dart';

class MockDataService {
  static final UserModel currentUser = UserModel(
    id: 'u1',
    name: 'Jonathan Walters',
    email: 'jonathan@propify.com',
    avatarUrl:
        'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=500',
    role: 'Premium Partner Agent',
  );

  static final List<PropertyModel> properties = [
    PropertyModel(
      id: 'p1',
      title: 'Skyline Modern Penthouse',
      location: 'Downtown District, NY',
      price: 1250000,
      type: 'Penthouse',
      purpose: 'Sale',
      bedrooms: 4,
      bathrooms: 3,
      area: 1850,
      rating: 4.8,
      imageUrl:
          'https://images.unsplash.com/photo-1494526585095-c41746248156?w=1200',
      gallery: [
        'https://images.unsplash.com/photo-1494526585095-c41746248156?w=1200',
        'https://images.unsplash.com/photo-1512918728675-ed5a9ecdebfd?w=1200',
        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=1200',
      ],
      description:
          'A premium penthouse with city skyline views, floor-to-ceiling windows, and smart home integration.',
      owner: currentUser,
      isFeatured: true,
    ),
    PropertyModel(
      id: 'p2',
      title: 'Garden View Family Home',
      location: 'Suburban Hills, CA',
      price: 850000,
      type: 'Villa',
      purpose: 'Sale',
      bedrooms: 4,
      bathrooms: 3,
      area: 3100,
      rating: 4.7,
      imageUrl:
          'https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=1200',
      gallery: [
        'https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=1200',
        'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=1200',
      ],
      description:
          'Spacious villa with private garden, natural lighting, and premium interiors.',
      owner: currentUser,
      isFeatured: true,
    ),
    PropertyModel(
      id: 'p3',
      title: 'Urban Loft Apartment',
      location: 'Old Town, WA',
      price: 650000,
      type: 'Loft',
      purpose: 'Sale',
      bedrooms: 2,
      bathrooms: 2,
      area: 1250,
      rating: 4.6,
      imageUrl:
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=1200',
      gallery: [
        'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=1200',
      ],
      description:
          'Contemporary loft with open plan layout and industrial-modern finishes.',
      owner: currentUser,
    ),
    PropertyModel(
      id: 'p4',
      title: 'Cozy Waterfront Studio',
      location: 'Bay Harbor, FL',
      price: 420000,
      type: 'Apartment',
      purpose: 'Rent',
      bedrooms: 1,
      bathrooms: 1,
      area: 750,
      rating: 4.5,
      imageUrl:
          'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=1200',
      gallery: [
        'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=1200',
      ],
      description:
          'Compact and elegant waterfront studio near cafes and beach walkways.',
      owner: currentUser,
    ),
  ];

  static final List<AppNotificationModel> notifications = [
    AppNotificationModel(
      id: 'n1',
      title: 'Price Drop Alert!',
      body: 'The villa in Beverly Hills dropped by \$50,000.',
      time: DateTime.now().subtract(const Duration(hours: 2)),
      section: 'Today',
      type: 'home',
      isNew: true,
    ),
    AppNotificationModel(
      id: 'n2',
      title: 'Account Verified',
      body: 'Your profile has been successfully verified.',
      time: DateTime.now().subtract(const Duration(hours: 5)),
      section: 'Today',
      type: 'info',
    ),
    AppNotificationModel(
      id: 'n3',
      title: 'Security Login',
      body: 'New login detected from Chrome in New York.',
      time: DateTime.now().subtract(const Duration(days: 2)),
      section: 'This Week',
      type: 'security',
    ),
  ];

  static final List<MessageModel> messages = [
    MessageModel(
      id: 'm1',
      senderName: 'Sarah Jenkins',
      senderAvatar:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500',
      subject: 'RE: Skyline Modern Apartment',
      preview: 'Is the apartment still available for a viewing?',
      time: '10:25 AM',
      isOnline: true,
      unreadCount: 2,
    ),
    MessageModel(
      id: 'm2',
      senderName: 'Michael Chen',
      senderAvatar:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=500',
      subject: 'RE: Green Valley Villa',
      preview: 'I have sent the documents to your email.',
      time: 'Yesterday',
    ),
  ];
}
