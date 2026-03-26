import '../providers/property_provider.dart';

class PropertyController {
  void toggleFavorite(PropertyProvider provider, String propertyId) {
    provider.toggleFavorite(propertyId);
  }
}
