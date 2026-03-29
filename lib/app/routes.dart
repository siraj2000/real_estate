import 'package:flutter/material.dart';
import '../models/property_model.dart';
import '../views/add_property/add_property_screen.dart';
import '../views/auth/auth_screen.dart';
import '../views/chat/chat_screen.dart';
import '../views/favorites/favorites_screen.dart';
import '../views/filter/filter_screen.dart';
import '../views/home/home_screen.dart';
import '../views/map/map_screen.dart';
import '../views/my_properties/my_properties_screen.dart';
import '../views/notifications/notifications_screen.dart';
import '../views/onboarding/onboarding_screen.dart';
import '../views/profile/profile_screen.dart';
import '../views/property_details/property_details_screen.dart';
import '../views/search/search_results_screen.dart';
import '../views/splash/splash_screen.dart';
import '../views/common/placeholder_screen.dart';

class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const auth = '/auth';
  static const home = '/home';
  static const search = '/search';
  static const filter = '/filter';
  static const details = '/details';
  static const favorites = '/favorites';
  static const map = '/map';
  static const addProperty = '/add-property';
  static const myProperties = '/my-properties';
  static const notifications = '/notifications';
  static const chat = '/chat';
  static const profile = '/profile';
  static const placeholder = '/placeholder';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _page(const SplashScreen());
      case onboarding:
        return _page(const OnboardingScreen());
      case auth:
        return _page(const AuthScreen());
      case home:
        return _page(const HomeScreen());
      case search:
        return _page(const SearchResultsScreen());
      case filter:
        return _page(const FilterScreen());
      case details:
        final property = settings.arguments as PropertyModel?;
        return _page(PropertyDetailsScreen(property: property));
      case favorites:
        return _page(const FavoritesScreen());
      case map:
        return _page(const MapScreen());
      case addProperty:
        return _page(const AddPropertyScreen());
      case myProperties:
        return _page(const MyPropertiesScreen());
      case notifications:
        return _page(const NotificationsScreen());
      case chat:
        return _page(const ChatScreen());
      case profile:
        return _page(const ProfileScreen());
      case placeholder:
        final args = settings.arguments as Map<String, String>? ?? {};
        return _page(
          PlaceholderScreen(
            title: args['title'] ?? 'Coming Soon',
            subtitle: args['subtitle'] ?? 'This screen is under development.',
          ),
        );
      default:
        return _page(
          const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }

  static MaterialPageRoute _page(Widget child) =>
      MaterialPageRoute(builder: (_) => child);
}
