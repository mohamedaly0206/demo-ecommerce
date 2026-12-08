import 'package:injectable/injectable.dart';

import '../../../../config/security_storage/security_storage.dart';
import '../models/wishlist_item_dto.dart';
import 'wishlist_local_data_source_contract.dart';

@Injectable(as: WishlistLocalDataSourceContract)
class WishlistLocalDataSourceImp implements WishlistLocalDataSourceContract {
  final SecurityStorage _securityStorage;
  static const String _wishlistKey = 'user_wishlist_items';

  WishlistLocalDataSourceImp(this._securityStorage);

  @override
  Future<List<WishlistItemDto>> getWishlistItems() async {
    final rawJson = await _securityStorage.getSecuredString(_wishlistKey);
    if (rawJson.isEmpty) {
      return [];
    }
    try {
      return wishlistItemDtoListFromJson(rawJson);
    } catch (_) {
      return [];
    }
  }

  @override
  Future<List<WishlistItemDto>> saveWishlistItems(
    List<WishlistItemDto> items,
  ) async {
    final encoded = wishlistItemDtoListToJson(items);
    await _securityStorage.setSecuredString(_wishlistKey, encoded);
    return items;
  }

  @override
  Future<void> clearWishlist() async {
    await _securityStorage.deleteSecuredString(_wishlistKey);
  }
}
