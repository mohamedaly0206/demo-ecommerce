import '../../../../config/base_response/base_response.dart';
import '../entities/wishlist_item_entity.dart';

abstract class WishlistRepoContract {
  Future<BaseResponse<List<WishlistItemEntity>>> getWishlist();
  Future<BaseResponse<List<WishlistItemEntity>>> toggleWishlist(
    WishlistItemEntity item,
  );
  Future<BaseResponse<List<WishlistItemEntity>>> removeFromWishlist(
    int productId,
  );
  Future<BaseResponse<void>> clearWishlist();
}
