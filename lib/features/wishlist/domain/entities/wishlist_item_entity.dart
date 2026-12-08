import 'package:equatable/equatable.dart';
import '../../../home/domain/entities/category_entity.dart';
import '../../../home/domain/entities/product_entity.dart';

class WishlistItemEntity extends Equatable {
  final int id;
  final String title;
  final double price;
  final String imageUrl;
  final double? rating;
  final double? discountPercentage;
  final String? brand;
  final String? categoryName;

  const WishlistItemEntity({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    this.rating,
    this.discountPercentage,
    this.brand,
    this.categoryName,
  });

  factory WishlistItemEntity.fromProduct(ProductEntity product) {
    return WishlistItemEntity(
      id: product.id ?? 0,
      title: product.title ?? '',
      price: (product.price ?? 0).toDouble(),
      imageUrl: product.firstImage,
      rating: product.rating,
      discountPercentage: product.discountPercentage,
      brand: product.brand,
      categoryName: product.category?.name,
    );
  }

  ProductEntity toProductEntity() {
    return ProductEntity(
      id: id,
      title: title,
      price: price,
      images: imageUrl.isNotEmpty ? [imageUrl] : const [],
      thumbnail: imageUrl,
      rating: rating,
      discountPercentage: discountPercentage,
      brand: brand,
      category: categoryName == null
          ? null
          : CategoryEntity(slug: categoryName, name: categoryName),
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        price,
        imageUrl,
        rating,
        discountPercentage,
        brand,
        categoryName,
      ];
}
