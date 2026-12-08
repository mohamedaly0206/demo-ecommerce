import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable {
  final int productId;
  final String title;
  final double price;
  final String imageUrl;
  final int quantity;


  const CartItemEntity({
    required this.productId,
    required this.title,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
  
  });

  String get id => '$productId';

  double get totalPrice => price * quantity;

  CartItemEntity copyWith({
    int? productId,
    String? title,
    double? price,
    String? imageUrl,
    int? quantity,
    String? selectedSize,
    int? selectedColor,
  }) {
    return CartItemEntity(
      productId: productId ?? this.productId,
      title: title ?? this.title,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      quantity: quantity ?? this.quantity,
    
    );
  }

  @override
  List<Object?> get props => [
    productId,
    title,
    price,
    imageUrl,
    quantity,
   
  ];
}
