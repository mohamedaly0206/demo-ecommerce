import 'dart:convert';
import '../../domain/entities/wishlist_item_entity.dart';

List<WishlistItemDto> wishlistItemDtoListFromJson(String str) =>
    (json.decode(str) as List<dynamic>)
        .map((e) => WishlistItemDto.fromJson(e as Map<String, dynamic>))
        .toList();

String wishlistItemDtoListToJson(List<WishlistItemDto> data) =>
    json.encode(data.map((e) => e.toJson()).toList());

class WishlistItemDto {
  final int id;
  final String title;
  final double price;
  final String imageUrl;
  final double? rating;
  final double? discountPercentage;
  final String? brand;
  final String? categoryName;

  const WishlistItemDto({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    this.rating,
    this.discountPercentage,
    this.brand,
    this.categoryName,
  });

  factory WishlistItemDto.fromJson(Map<String, dynamic> json) {
    return WishlistItemDto(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['imageUrl'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble(),
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble(),
      brand: json['brand'] as String?,
      categoryName: json['categoryName'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'price': price,
        'imageUrl': imageUrl,
        'rating': rating,
        'discountPercentage': discountPercentage,
        'brand': brand,
        'categoryName': categoryName,
      };

  factory WishlistItemDto.fromDomain(WishlistItemEntity entity) {
    return WishlistItemDto(
      id: entity.id,
      title: entity.title,
      price: entity.price,
      imageUrl: entity.imageUrl,
      rating: entity.rating,
      discountPercentage: entity.discountPercentage,
      brand: entity.brand,
      categoryName: entity.categoryName,
    );
  }

  WishlistItemEntity toDomain() {
    return WishlistItemEntity(
      id: id,
      title: title,
      price: price,
      imageUrl: imageUrl,
      rating: rating,
      discountPercentage: discountPercentage,
      brand: brand,
      categoryName: categoryName,
    );
  }
}
