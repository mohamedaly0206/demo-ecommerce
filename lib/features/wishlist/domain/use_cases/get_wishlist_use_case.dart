import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../entities/wishlist_item_entity.dart';
import '../repo/wishlist_repo_contract.dart';

@injectable
class GetWishlistUseCase {
  final WishlistRepoContract _wishlistRepo;

  GetWishlistUseCase(this._wishlistRepo);

  Future<BaseResponse<List<WishlistItemEntity>>> call() {
    return _wishlistRepo.getWishlist();
  }
}
