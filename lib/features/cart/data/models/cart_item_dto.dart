import 'dart:convert';

import '../../domain/entities/cart_item_entity.dart';

class CartItemDto {
  final int productId;
  final String title;
  final double price;
  final String imageUrl;
  final int quantity;


  CartItemDto({
    required this.productId,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.quantity,

  });

  String get id => '$productId';

  factory CartItemDto.fromJson(Map<String, dynamic> json) {
    return CartItemDto(
      productId: json['productId'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['imageUrl'] as String? ?? '',
      quantity: json['quantity'] as int? ?? 1,
      
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'title': title,
      'price': price,
      'imageUrl': imageUrl,
      'quantity': quantity,
    };
  }

  CartItemEntity toDomain() {
    return CartItemEntity(
      productId: productId,
      title: title,
      price: price,
      imageUrl: imageUrl,
      quantity: quantity,
    
    );
  }

  factory CartItemDto.fromDomain(CartItemEntity entity) {
    return CartItemDto(
      productId: entity.productId,
      title: entity.title,
      price: entity.price,
      imageUrl: entity.imageUrl,
      quantity: entity.quantity,
    
    );
  }
}

List<CartItemDto> cartItemDtoListFromJson(String str) {
  if (str.isEmpty) return [];
  final decoded = json.decode(str);
  if (decoded is List) {
    return decoded
        .map((x) => CartItemDto.fromJson(x as Map<String, dynamic>))
        .toList();
  }
  return [];
}

String cartItemDtoListToJson(List<CartItemDto> data) =>
    json.encode(data.map((x) => x.toJson()).toList());
