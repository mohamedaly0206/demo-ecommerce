import '../../../../config/base_response/base_response.dart';
import '../entities/category_entity.dart';
import '../entities/product_entity.dart';

abstract class HomeRepoContract {
  Future<BaseResponse<List<CategoryEntity>>> getCategories();
  Future<BaseResponse<List<ProductEntity>>> getProductsByCategory({
    required String categorySlug,
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  });
  Future<BaseResponse<List<ProductEntity>>> getAllProducts({
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  });
  Future<BaseResponse<List<ProductEntity>>> searchProducts({
    required String query,
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  });
  Future<BaseResponse<ProductEntity>> getProductById(int id);
}
