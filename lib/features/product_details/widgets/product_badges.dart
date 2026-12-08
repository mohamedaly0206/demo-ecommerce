import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';
import '../../../core/values/app_strings.dart';
import '../../home/domain/entities/product_entity.dart';

class ProductBadges extends StatelessWidget {
  final ProductEntity product;

  const ProductBadges({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final hasDiscount =
        product.discountPercentage != null && product.discountPercentage! > 0;
    final inStock = (product.stock ?? 0) > 0;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (product.brand != null && product.brand!.isNotEmpty)
          Chip(
            label: Text(
              product.brand!,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: AppTheme.background,
            visualDensity: VisualDensity.compact,
          ),
        if (product.rating != null)
          _Badge(
            backgroundColor: Colors.amber.withValues(alpha: 0.15),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  product.rating!.toStringAsFixed(1),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        if (hasDiscount)
          _Badge(
            backgroundColor: AppTheme.accent.withValues(alpha: 0.12),
            child: Text(
              '-${product.discountPercentage!.toStringAsFixed(0)}% ${AppStrings.off}',
              style: const TextStyle(
                color: AppTheme.accent,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        _Badge(
          backgroundColor:
              (inStock ? Colors.green : Colors.red).withValues(alpha: 0.12),
          child: Text(
            inStock
                ? '${AppStrings.inStock} (${product.stock})'
                : AppStrings.outOfStock,
            style: TextStyle(
              color: inStock ? Colors.green.shade700 : Colors.red,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  final Color backgroundColor;
  final Widget child;

  const _Badge({
    required this.backgroundColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}
