import 'package:flutter/material.dart';

import '../../../core/values/app_strings.dart';
import '../../home/domain/entities/product_entity.dart';
import 'review_card.dart';

class ProductReviewsSection extends StatelessWidget {
  final ProductEntity product;

  const ProductReviewsSection({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final reviews = product.reviews ?? const [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${AppStrings.reviews} (${reviews.length})',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        if (reviews.isEmpty)
          Text(
            AppStrings.noReviewsYet,
            style: TextStyle(color: Colors.grey.shade600),
          )
        else
          ...reviews.map((review) => ReviewCard(review: review)),
      ],
    );
  }
}
