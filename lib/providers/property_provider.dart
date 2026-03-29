import 'package:flutter/foundation.dart';
import '../models/property_model.dart';
import '../services/property_service.dart';

class PropertyProvider extends ChangeNotifier {
  final PropertyService _service = PropertyService();
  List<PropertyModel> properties = [];
  bool isLoading = false;

  Future<void> loadProperties() async {
    isLoading = true;
    notifyListeners();
    properties = await _service.fetchProperties();
    isLoading = false;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    final item = properties.firstWhere((e) => e.id == id);
    item.isFavorite = !item.isFavorite;
    notifyListeners();
  }

  void addProperty(PropertyModel property) {
    properties = [property, ...properties];
    notifyListeners();
  }

  List<PropertyModel> get featured =>
      properties.where((e) => e.isFeatured).toList();
  List<PropertyModel> get favorites =>
      properties.where((e) => e.isFavorite).toList();
}
