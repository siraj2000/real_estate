import '../models/property_model.dart';
import 'mock_data_service.dart';

class PropertyService {
  Future<List<PropertyModel>> fetchProperties() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockDataService.properties;
  }
}
