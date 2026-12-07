import 'package:demo_ecommerce/features/home/domain/entities/category_entity.dart';
import 'package:demo_ecommerce/features/home/domain/entities/product_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_dto.g.dart';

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

  const ProductsDto({
    this.id,
    this.title,
    this.price,
    this.description,
    this.category,
    this.images,
    this.thumbnail,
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
    );
  }
}