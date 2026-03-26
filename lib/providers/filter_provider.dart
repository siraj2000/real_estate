import 'package:flutter/foundation.dart';
import '../models/filter_model.dart';

class FilterProvider extends ChangeNotifier {
  FilterModel filter = FilterModel();

  void setPurpose(String value) {
    filter.purpose = value;
    notifyListeners();
  }

  void setType(String value) {
    filter.type = value;
    notifyListeners();
  }

  void setBedrooms(int value) {
    filter.bedrooms = value;
    notifyListeners();
  }

  void setFurnished(bool value) {
    filter.furnished = value;
    notifyListeners();
  }
}
