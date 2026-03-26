import 'package:flutter/foundation.dart';

class NavigationProvider extends ChangeNotifier {
  int index = 0;
  void setIndex(int value) {
    index = value;
    notifyListeners();
  }
}
