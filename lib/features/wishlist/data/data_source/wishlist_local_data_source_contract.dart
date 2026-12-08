import '../models/wishlist_item_dto.dart';

abstract class WishlistLocalDataSourceContract {
  Future<List<WishlistItemDto>> getWishlistItems();
  Future<List<WishlistItemDto>> saveWishlistItems(List<WishlistItemDto> items);
  Future<void> clearWishlist();
}
