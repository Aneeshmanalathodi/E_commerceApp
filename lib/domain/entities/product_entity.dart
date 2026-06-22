import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final double rating;
  final int ratingCount;
  final String image;

  const ProductEntity({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.rating,
    required this.ratingCount,
    required this.image,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    price,
    description,
    category,
    rating,
    ratingCount,
    image,
  ];

  ProductEntity copyWith({
    int? id,
    String? title,
    double? price,
    String? description,
    String? category,
    double? rating,
    int? ratingCount,
    String? image,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      description: description ?? this.description,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
      image: image ?? this.image,
    );
  }
}
