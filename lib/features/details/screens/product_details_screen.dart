import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../config/base_response/base_response.dart';
import '../../../config/di/di.dart';
import '../../../core/dummy_data.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/values/app_strings.dart';
import '../../../core/widgets/primary_button.dart';
import '../../cart/domain/entities/cart_item_entity.dart';
import '../../cart/presentation/cubit/cart_cubit.dart';
import '../../home/domain/entities/product_entity.dart';
import '../../home/domain/use_cases/get_product_by_id_use_case.dart';
import '../widgets/color_selector.dart';
import '../widgets/size_selector.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product? product;
  final String? productId;

  const ProductDetailsScreen({super.key, this.product, this.productId})
    : assert(
        product != null || productId != null,
        'Either product or productId must be provided',
      );

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  Product? _product;
  bool _isLoading = false;
  String? _errorMessage;
  late Color _selectedColor;
  late String _selectedSize;

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      _initProduct(widget.product!);
    } else if (widget.productId != null) {
      _loadProduct(widget.productId!);
    }
  }

  void _initProduct(Product product) {
    _product = product;
    _selectedColor = product.colors.isNotEmpty
        ? product.colors.first
        : Colors.black;
    _selectedSize =
        product.sizes.isNotEmpty ? product.sizes.first : AppStrings.oneSize;
  }

  Future<void> _loadProduct(String id) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final parsedId = int.tryParse(id);
    if (parsedId == null) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = AppStrings.failedToLoadProductDetails;
        });
      }
      return;
    }

    final response = await getIt<GetProductByIdUseCase>().call(parsedId);
    if (!mounted) return;

    switch (response) {
      case SuccessBaseResponse<ProductEntity> successResponse:
        final entity = successResponse.data;
        final fetchedProduct = Product(
          id: (entity.id ?? parsedId).toString(),
          name: entity.title ?? '${AppStrings.productNumberPrefix}$id',
          description: entity.description ?? '',
          price: (entity.price ?? 0).toDouble(),
          imageUrl: entity.firstImage.isNotEmpty
              ? entity.firstImage
              : 'https://picsum.photos/seed/product/300/300',
          colors: const [Colors.black, Colors.blueGrey, Colors.brown],
          sizes: const ['S', 'M', 'L', 'XL'],
        );
        setState(() {
          _isLoading = false;
          _initProduct(fetchedProduct);
        });
      case ErrorBaseResponse<ProductEntity> errorResponse:
        setState(() {
          _isLoading = false;
          _errorMessage = errorResponse.errorMessage;
        });
    }
  }

 

  void _handleBackNavigation() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.mainNavigationScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(
          backgroundColor: AppTheme.background,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 16),
            onPressed: _handleBackNavigation,
          ),
        ),
        body: Center(child: CircularProgressIndicator(color: AppTheme.primary)),
      );
    }

    if (_errorMessage != null || _product == null) {
      return Scaffold(
        backgroundColor: AppTheme.background,
        appBar: AppBar(
          backgroundColor: AppTheme.background,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 16),
            onPressed: _handleBackNavigation,
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Colors.redAccent,
                  size: 64,
                ),
                const SizedBox(height: 16),
                Text(
                  _errorMessage ?? AppStrings.productNotFound,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: widget.productId != null
                      ? () => _loadProduct(widget.productId!)
                      : _handleBackNavigation,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(AppStrings.tryAgain),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final product = _product!;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            backgroundColor: AppTheme.background,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back_ios_new, size: 16),
              ),
              onPressed: _handleBackNavigation,
            ),
            actions: [
             
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.favorite_border, size: 18),
                ),
                onPressed: () {},
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'product-${product.id}',
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey.shade200,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.image_not_supported_outlined,
                      size: 64,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              transform: Matrix4.translationValues(0.0, -32.0, 0.0),
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 24.0,
                  right: 24.0,
                  top: 60.0,
                  bottom: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            product.name,
                            style: Theme.of(context).textTheme.headlineLarge
                                ?.copyWith(fontSize: 28, height: 1.2),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: Theme.of(context).textTheme.headlineLarge
                              ?.copyWith(color: AppTheme.primary, fontSize: 24),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      AppStrings.description,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.6,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      AppStrings.selectColor,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ColorSelector(
                      colors: product.colors,
                      selectedColor: _selectedColor,
                      onColorSelected: (color) {
                        setState(() {
                          _selectedColor = color;
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    Text(
                      AppStrings.selectSize,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizeSelector(
                      sizes: product.sizes,
                      selectedSize: _selectedSize,
                      onSizeSelected: (size) {
                        setState(() {
                          _selectedSize = size;
                        });
                      },
                    ),
                    const SizedBox(height: 32),
                    PrimaryButton(
                      text: AppStrings.addToCart,
                      onPressed: () {
                        final item = CartItemEntity(
                          productId: int.tryParse(product.id) ?? 0,
                          title: product.name,
                          price: product.price,
                          imageUrl: product.imageUrl,
                          quantity: 1,
                          selectedSize: _selectedSize,
                          selectedColor: _selectedColor.toARGB32(),
                        );
                        context.read<CartCubit>().addToCart(item);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${product.name} ${AppStrings.addedToCart}',
                            ),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            backgroundColor: AppTheme.primary,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
