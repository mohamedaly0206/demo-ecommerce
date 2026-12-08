import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../entities/product_entity.dart';
import '../repo/home_repo_contract.dart';

@injectable
class GetProductByIdUseCase {
  final HomeRepoContract _homeRepoContract;

  GetProductByIdUseCase(this._homeRepoContract);

  Future<BaseResponse<ProductEntity>> call(int id) {
    return _homeRepoContract.getProductById(id);
  }
}
