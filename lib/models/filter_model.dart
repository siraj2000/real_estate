class FilterModel {
  String purpose;
  String location;
  RangeValuesPrice price;
  String type;
  int bedrooms;
  RangeValuesArea area;
  bool furnished;

  FilterModel({
    this.purpose = 'Sale',
    this.location = 'Dubai, United Arab Emirates',
    this.price = const RangeValuesPrice(150000, 2500000),
    this.type = 'Villa',
    this.bedrooms = 3,
    this.area = const RangeValuesArea(500, 3500),
    this.furnished = false,
  });
}

class RangeValuesPrice {
  final double min;
  final double max;
  const RangeValuesPrice(this.min, this.max);
}

class RangeValuesArea {
  final double min;
  final double max;
  const RangeValuesArea(this.min, this.max);
}
