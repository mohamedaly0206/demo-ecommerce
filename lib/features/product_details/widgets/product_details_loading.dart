import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';

class ProductDetailsLoading extends StatelessWidget {
  final VoidCallback onBack;

  const ProductDetailsLoading({
    super.key,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 16),
          onPressed: onBack,
        ),
      ),
      body: const Center(
        child: CircularProgressIndicator(color: AppTheme.primary),
      ),
    );
  }
}
