import 'package:flutter/material.dart';

import '../../../core/theme/theme.dart';

class ProductImageGallery extends StatefulWidget {
  final int productId;
  final List<String> images;

  const ProductImageGallery({
    super.key,
    required this.productId,
    required this.images,
  });

  @override
  State<ProductImageGallery> createState() => _ProductImageGalleryState();
}

class _ProductImageGalleryState extends State<ProductImageGallery> {
  int _currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Hero(
          tag: 'product-${widget.productId}',
          child: widget.images.isNotEmpty
              ? PageView.builder(
                  itemCount: widget.images.length,
                  onPageChanged: (index) {
                    setState(() => _currentImageIndex = index);
                  },
                  itemBuilder: (_, index) {
                    return Image.network(
                      widget.images[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (_, __, ___) => _imageFallback(),
                    );
                  },
                )
              : _imageFallback(),
        ),
        if (widget.images.length > 1)
          Positioned(
            bottom: 44,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                widget.images.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: _currentImageIndex == index ? 18 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: _currentImageIndex == index
                        ? AppTheme.primary
                        : Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _imageFallback() {
    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: const Icon(
        Icons.image_not_supported_outlined,
        size: 64,
        color: Colors.grey,
      ),
    );
  }
}
