import 'user_model.dart';

class PropertyModel {
  final String id;
  final String title;
  final String location;
  final double price;
  final String type;
  final String purpose;
  final int bedrooms;
  final int bathrooms;
  final double area;
  final double rating;
  final String imageUrl;
  final List<String> gallery;
  final String description;
  final bool isFeatured;
  final UserModel owner;
  bool isFavorite;

  PropertyModel({
    required this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.type,
    required this.purpose,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.rating,
    required this.imageUrl,
    required this.gallery,
    required this.description,
    required this.owner,
    this.isFeatured = false,
    this.isFavorite = false,
  });
}
