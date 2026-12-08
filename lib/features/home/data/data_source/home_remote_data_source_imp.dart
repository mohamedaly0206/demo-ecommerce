import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../../../../core/errors/failures.dart';
import '../api_client/home_api_client.dart';
import '../models/category_dto.dart';
import '../models/product_dto.dart';
import 'home_remote_data_source_contract.dart';

@Injectable(as: HomeRemoteDataSourceContract)
class HomeRemoteDataSourceImp implements HomeRemoteDataSourceContract {
  final HomeApiClient _homeApiClient;

  HomeRemoteDataSourceImp(this._homeApiClient);

  Future<BaseResponse<T>> _safeApiCall<T>(Future<T> Function() call) async {
    try {
      final response = await call();
      return SuccessBaseResponse<T>(data: response);
    } catch (e) {
      return ErrorBaseResponse<T>(
        errorMessage: ServerFailure.failureHandler(e).errorMessage,
      );
    }
  }

  @override
  Future<BaseResponse<List<CategoryDto>>> getCategories() {
    return _safeApiCall(() => _homeApiClient.getCategories());
  }

  @override
  Future<BaseResponse<List<ProductsDto>>> getProductsByCategory({
    required String categorySlug,
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  }) {
    return _safeApiCall(
      () => _homeApiClient.getProductsByCategory(
        categorySlug: categorySlug,
        limit: limit,
        skip: skip,
        sortBy: sortBy,
        order: order,
      ),
    );
  }

  @override
  Future<BaseResponse<List<ProductsDto>>> getAllProducts({
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  }) {
    return _safeApiCall(
      () => _homeApiClient.getAllProducts(
        limit: limit,
        skip: skip,
        sortBy: sortBy,
        order: order,
      ),
    );
  }

  @override
  Future<BaseResponse<List<ProductsDto>>> searchProducts({
    required String query,
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  }) {
    return _safeApiCall(
      () => _homeApiClient.searchProducts(
        query: query,
        limit: limit,
        skip: skip,
        sortBy: sortBy,
        order: order,
      ),
    );
  }

  @override
  Future<BaseResponse<ProductsDto>> getProductById(int id) {
    return _safeApiCall(() => _homeApiClient.getProductById(id));
  }
}
