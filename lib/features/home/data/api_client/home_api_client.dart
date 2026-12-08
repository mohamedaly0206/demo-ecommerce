import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/values/api_endpoints.dart';
import '../models/category_dto.dart';
import '../models/product_dto.dart';

@lazySingleton
class HomeApiClient {
  final Dio _dio;

  HomeApiClient(this._dio);

  // Categories
  Future<List<CategoryDto>> getCategories() async {
    final response = await _dio.get(ApiEndpoints.categories);

    final data = response.data as List<dynamic>;

    return data
        .map((e) => CategoryDto.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // Products by Category
  Future<List<ProductsDto>> getProductsByCategory({
    required String categorySlug,
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  }) async {
    final response = await _dio.get(
      ApiEndpoints.categoryProducts(categorySlug),
      queryParameters: {
        'limit': ?limit,
        'skip': ?skip,
        'sortBy': ?sortBy,
        'order': ?order,
      },
    );

    final data = response.data['products'] as List<dynamic>;

    return data
        .map((e) => ProductsDto.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // All Products
  Future<List<ProductsDto>> getAllProducts({
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  }) async {
    final response = await _dio.get(
      ApiEndpoints.products,
      queryParameters: {
        'limit': ?limit,
        'skip': ?skip,
        'sortBy': ?sortBy,
        'order': ?order,
      },
    );

    final data = response.data['products'] as List<dynamic>;

    return data
        .map((e) => ProductsDto.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // Product Details
  Future<ProductsDto> getProductById(int id) async {
    final response = await _dio.get(
      ApiEndpoints.productDetails(id),
    );

    return ProductsDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  // Search Products
  Future<List<ProductsDto>> searchProducts({
    required String query,
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  }) async {
    final response = await _dio.get(
      ApiEndpoints.searchProducts,
      queryParameters: {
        'q': query,
        'limit': ?limit,
        'skip': ?skip,
        'sortBy': ?sortBy,
        'order': ?order,
      },
    );

    final data = response.data['products'] as List<dynamic>;

    return data
        .map((e) => ProductsDto.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
