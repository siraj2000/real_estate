import 'package:flutter/foundation.dart';
import 'property_provider.dart';

class FavoritesProvider extends ChangeNotifier {
  void toggle(PropertyProvider provider, String propertyId) {
    provider.toggleFavorite(propertyId);
    notifyListeners();
  }
}
