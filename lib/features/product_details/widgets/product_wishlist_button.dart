import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';

class ProductWishlistButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onPressed;

  const ProductWishlistButton({
    super.key,
    required this.isFavorite,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.9),
          shape: BoxShape.circle,
        ),
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          size: 18,
          color: AppTheme.accent,
        ),
      ),
    );
  }
}
