import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../entities/wishlist_item_entity.dart';
import '../repo/wishlist_repo_contract.dart';

@injectable
class RemoveFromWishlistUseCase {
  final WishlistRepoContract _wishlistRepo;

  RemoveFromWishlistUseCase(this._wishlistRepo);

  Future<BaseResponse<List<WishlistItemEntity>>> call(int productId) {
    return _wishlistRepo.removeFromWishlist(productId);
  }
}
