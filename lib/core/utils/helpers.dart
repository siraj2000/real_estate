String formatPrice(double value, {bool rent = false}) {
  final formatted = value >= 1000000
      ? '\$${(value / 1000000).toStringAsFixed(2)}M'
      : '\$${value.toStringAsFixed(0)}';
  return rent ? '$formatted/mo' : formatted;
}
