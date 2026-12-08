import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/theme.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/widgets/primary_button.dart';
import '../../cart/domain/entities/cart_item_entity.dart';
import '../../cart/presentation/cubit/cart_cubit.dart';
import '../../home/domain/entities/product_entity.dart';

class AddToCartButton extends StatelessWidget {
  final ProductEntity product;

  const AddToCartButton({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final productId = product.id ?? 0;

    return PrimaryButton(
      text: AppStrings.addToCart,
      onPressed: () {
        final item = CartItemEntity(
          productId: productId,
          title: product.title ?? '',
          price: (product.price ?? 0).toDouble(),
          imageUrl: product.firstImage,
          quantity: 1,
        );

        context.read<CartCubit>().addToCart(item);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${product.title ?? ''} ${AppStrings.addedToCart}',
            ),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            backgroundColor: AppTheme.primary,
          ),
        );
      },
    );
  }
}
