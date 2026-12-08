import 'package:demo_ecommerce/features/home/domain/entities/category_entity.dart';
import 'package:demo_ecommerce/features/home/domain/entities/product_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_dto.g.dart';

@JsonSerializable()
class ReviewDto {
  @JsonKey(name: 'rating')
  final int? rating;

  @JsonKey(name: 'comment')
  final String? comment;

  @JsonKey(name: 'date')
  final DateTime? date;

  @JsonKey(name: 'reviewerName')
  final String? reviewerName;

  const ReviewDto({
    this.rating,
    this.comment,
    this.date,
    this.reviewerName,
  });

  factory ReviewDto.fromJson(Map<String, dynamic> json) =>
      _$ReviewDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ReviewDtoToJson(this);

  ReviewEntity toDomain() {
    return ReviewEntity(
      rating: rating,
      comment: comment,
      date: date,
      reviewerName: reviewerName,
    );
  }
}

@JsonSerializable()
class ProductsDto {
  @JsonKey(name: 'id')
  final int? id;

  @JsonKey(name: 'title')
  final String? title;

  @JsonKey(name: 'price')
  final double? price;

  @JsonKey(name: 'description')
  final String? description;

  // DummyJSON returns the category as a String.
  @JsonKey(name: 'category')
  final String? category;

  @JsonKey(name: 'images')
  final List<String>? images;

  @JsonKey(name: 'thumbnail')
  final String? thumbnail;

  @JsonKey(name: 'rating')
  final double? rating;

  @JsonKey(name: 'discountPercentage')
  final double? discountPercentage;

  @JsonKey(name: 'stock')
  final int? stock;

  @JsonKey(name: 'brand')
  final String? brand;

  @JsonKey(name: 'reviews')
  final List<ReviewDto>? reviews;

  const ProductsDto({
    this.id,
    this.title,
    this.price,
    this.description,
    this.category,
    this.images,
    this.thumbnail,
    this.rating,
    this.discountPercentage,
    this.stock,
    this.brand,
    this.reviews,
  });

  factory ProductsDto.fromJson(Map<String, dynamic> json) =>
      _$ProductsDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProductsDtoToJson(this);

  ProductEntity toDomain() {
    return ProductEntity(
      id: id,
      title: title,
      price: price,
      description: description,
      category: category == null
          ? null
          : CategoryEntity(
              slug: category,
              name: category,
            ),
      images: images ?? (thumbnail != null ? [thumbnail!] : []),
      thumbnail: thumbnail,
      rating: rating,
      discountPercentage: discountPercentage,
      stock: stock,
      brand: brand,
      reviews: reviews?.map((r) => r.toDomain()).toList(),
    );
  }
}
