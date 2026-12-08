import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../entities/product_entity.dart';
import '../repo/home_repo_contract.dart';

@injectable
class SearchProductsUseCase {
  final HomeRepoContract _homeRepoContract;

  SearchProductsUseCase(this._homeRepoContract);

  Future<BaseResponse<List<ProductEntity>>> call({
    required String query,
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  }) {
    return _homeRepoContract.searchProducts(
      query: query,
      limit: limit,
      skip: skip,
      sortBy: sortBy,
      order: order,
    );
  }
}
