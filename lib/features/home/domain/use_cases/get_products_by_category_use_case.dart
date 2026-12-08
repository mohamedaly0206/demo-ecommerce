import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../entities/product_entity.dart';
import '../repo/home_repo_contract.dart';

@injectable
class GetProductsByCategoryUseCase {
  final HomeRepoContract _homeRepoContract;

  GetProductsByCategoryUseCase(this._homeRepoContract);

  Future<BaseResponse<List<ProductEntity>>> call({
    required String categorySlug,
    int? limit,
    int? skip,
    String? sortBy,
    String? order,
  }) {
    return _homeRepoContract.getProductsByCategory(
      categorySlug: categorySlug,
      limit: limit,
      skip: skip,
      sortBy: sortBy,
      order: order,
    );
  }
}
