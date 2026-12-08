import 'package:injectable/injectable.dart';
import '../../../../config/base_response/base_response.dart';
import '../entities/wishlist_item_entity.dart';
import '../repo/wishlist_repo_contract.dart';

@injectable
class ToggleWishlistUseCase {
  final WishlistRepoContract _wishlistRepo;

  ToggleWishlistUseCase(this._wishlistRepo);

  Future<BaseResponse<List<WishlistItemEntity>>> call(
    WishlistItemEntity item,
  ) {
    return _wishlistRepo.toggleWishlist(item);
  }
}
