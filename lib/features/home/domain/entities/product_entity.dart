import 'package:equatable/equatable.dart';

import 'category_entity.dart';

class ReviewEntity extends Equatable {
  final int? rating;
  final String? comment;
  final DateTime? date;
  final String? reviewerName;

  const ReviewEntity({
    this.rating,
    this.comment,
    this.date,
    this.reviewerName,
  });

  @override
  List<Object?> get props => [rating, comment, date, reviewerName];
}

class ProductEntity extends Equatable {
  final int? id;
  final String? title;
  final double? price;
  final String? description;
  final CategoryEntity? category;
  final List<String>? images;
  final String? thumbnail;
  final double? rating;
  final double? discountPercentage;
  final int? stock;
  final String? brand;
  final List<ReviewEntity>? reviews;

  const ProductEntity({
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

  String get firstImage {
    if (images != null && images!.isNotEmpty) {
      return images!.first.trim();
    }
    if (thumbnail != null && thumbnail!.isNotEmpty) {
      return thumbnail!.trim();
    }
    return '';
  }

  List<String> get galleryImages {
    final list = (images ?? [])
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    if (list.isNotEmpty) return list;
    if (thumbnail != null && thumbnail!.trim().isNotEmpty) {
      return [thumbnail!.trim()];
    }
    return [];
  }

  @override
  List<Object?> get props => [
        id,
        title,
        price,
        description,
        category,
        images,
        thumbnail,
        rating,
        discountPercentage,
        stock,
        brand,
        reviews,
      ];
}
