import '../providers/filter_provider.dart';

class FilterController {
  void setPurpose(FilterProvider provider, String purpose) {
    provider.setPurpose(purpose);
  }
}
