import '../../../../config/base_response/base_response.dart';
import '../models/category_dto.dart';
import '../models/product_dto.dart';

abstract class HomeRemoteDataSourceContract {
  Future<BaseResponse<List<CategoryDto>>> getCategories();
  Future<BaseResponse<List<ProductsDto>>> getProductsByCategory({
    required String categorySlug,
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  });
  Future<BaseResponse<List<ProductsDto>>> getAllProducts({
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  });
  Future<BaseResponse<List<ProductsDto>>> searchProducts({
    required String query,
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  });
  Future<BaseResponse<ProductsDto>> getProductById(int id);
}
