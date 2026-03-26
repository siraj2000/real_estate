import '../providers/navigation_provider.dart';

class HomeController {
  void onBottomTabChanged(NavigationProvider provider, int index) {
    provider.setIndex(index);
  }
}
