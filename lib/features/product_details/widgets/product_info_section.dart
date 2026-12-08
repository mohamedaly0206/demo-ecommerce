import 'package:flutter/material.dart';

import '../../home/domain/entities/product_entity.dart';
import 'add_to_cart_button.dart';
import 'product_badges.dart';
import 'product_description.dart';
import 'product_price_section.dart';
import 'product_reviews_section.dart';

class ProductInfoSection extends StatelessWidget {
  final ProductEntity product;

  const ProductInfoSection({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      transform: Matrix4.translationValues(0, -32, 0),
      child: Padding(
        padding: const EdgeInsets.only(
          left: 24,
          right: 24,
          top: 32,
          bottom: 24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductBadges(product: product),
            const SizedBox(height: 16),
            ProductPriceSection(product: product),
            const SizedBox(height: 24),
            ProductDescription(description: product.description ?? ''),
            const SizedBox(height: 28),
            AddToCartButton(product: product),
            const SizedBox(height: 28),
            ProductReviewsSection(product: product),
          ],
        ),
      ),
    );
  }
}
