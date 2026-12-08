import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/wishlist_item_entity.dart';
import '../../domain/repo/wishlist_repo_contract.dart';
import '../data_source/wishlist_local_data_source_contract.dart';
import '../models/wishlist_item_dto.dart';

@Injectable(as: WishlistRepoContract)
class WishlistRepoImp implements WishlistRepoContract {
  final WishlistLocalDataSourceContract _localDataSource;

  WishlistRepoImp(this._localDataSource);

  @override
  Future<BaseResponse<List<WishlistItemEntity>>> getWishlist() async {
    try {
      final items = await _localDataSource.getWishlistItems();
      return SuccessBaseResponse<List<WishlistItemEntity>>(
        data: items.map((e) => e.toDomain()).toList(),
      );
    } catch (e) {
      return ErrorBaseResponse<List<WishlistItemEntity>>(
        errorMessage: CacheFailure(e).errorMessage,
      );
    }
  }

  @override
  Future<BaseResponse<List<WishlistItemEntity>>> toggleWishlist(
    WishlistItemEntity item,
  ) async {
    try {
      final current = await _localDataSource.getWishlistItems();
      final exists = current.any((e) => e.id == item.id);
      final updated = exists
          ? current.where((e) => e.id != item.id).toList()
          : [WishlistItemDto.fromDomain(item), ...current];
      final saved = await _localDataSource.saveWishlistItems(updated);
      return SuccessBaseResponse<List<WishlistItemEntity>>(
        data: saved.map((e) => e.toDomain()).toList(),
      );
    } catch (e) {
      return ErrorBaseResponse<List<WishlistItemEntity>>(
        errorMessage: CacheFailure(e).errorMessage,
      );
    }
  }

  @override
  Future<BaseResponse<List<WishlistItemEntity>>> removeFromWishlist(
    int productId,
  ) async {
    try {
      final current = await _localDataSource.getWishlistItems();
      final updated = current.where((e) => e.id != productId).toList();
      final saved = await _localDataSource.saveWishlistItems(updated);
      return SuccessBaseResponse<List<WishlistItemEntity>>(
        data: saved.map((e) => e.toDomain()).toList(),
      );
    } catch (e) {
      return ErrorBaseResponse<List<WishlistItemEntity>>(
        errorMessage: CacheFailure(e).errorMessage,
      );
    }
  }

  @override
  Future<BaseResponse<void>> clearWishlist() async {
    try {
      await _localDataSource.clearWishlist();
      return SuccessBaseResponse<void>(data: null);
    } catch (e) {
      return ErrorBaseResponse<void>(
        errorMessage: CacheFailure(e).errorMessage,
      );
    }
  }
}
