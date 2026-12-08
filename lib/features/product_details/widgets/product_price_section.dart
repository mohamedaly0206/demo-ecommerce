import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';
import '../../home/domain/entities/product_entity.dart';

class ProductPriceSection extends StatelessWidget {
  final ProductEntity product;

  const ProductPriceSection({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            product.title ?? '',
            style: Theme.of(context)
                .textTheme
                .headlineLarge
                ?.copyWith(fontSize: 26, height: 1.2),
          ),
        ),
        const SizedBox(width: 16),
        Text(
          '\$${(product.price ?? 0).toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: AppTheme.primary,
                fontSize: 24,
              ),
        ),
      ],
    );
  }
}
