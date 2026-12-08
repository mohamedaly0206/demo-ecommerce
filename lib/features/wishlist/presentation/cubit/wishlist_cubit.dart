import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../../../../config/base_state/base_state.dart';
import '../../../../core/values/app_strings.dart';
import '../../../home/domain/entities/product_entity.dart';
import '../../domain/entities/wishlist_item_entity.dart';
import '../../domain/use_cases/clear_wishlist_use_case.dart';
import '../../domain/use_cases/get_wishlist_use_case.dart';
import '../../domain/use_cases/remove_from_wishlist_use_case.dart';
import '../../domain/use_cases/toggle_wishlist_use_case.dart';
import 'wishlist_state.dart';

@lazySingleton
class WishlistCubit extends Cubit<WishlistState> {
  final GetWishlistUseCase _getWishlistUseCase;
  final ToggleWishlistUseCase _toggleWishlistUseCase;
  final RemoveFromWishlistUseCase _removeFromWishlistUseCase;
  final ClearWishlistUseCase _clearWishlistUseCase;

  WishlistCubit(
    this._getWishlistUseCase,
    this._toggleWishlistUseCase,
    this._removeFromWishlistUseCase,
    this._clearWishlistUseCase,
  ) : super(const WishlistState());

  @override
  void emit(WishlistState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  Future<void> getWishlist() async {
    emit(state.copyWith(wishlistState: const BaseState(isLoading: true)));
    final response = await _getWishlistUseCase.call();
    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<List<WishlistItemEntity>> successResponse:
        emit(
          state.copyWith(
            wishlistState: BaseState(
              isLoading: false,
              data: successResponse.data,
            ),
          ),
        );
      case ErrorBaseResponse<List<WishlistItemEntity>> errorResponse:
        emit(
          state.copyWith(
            wishlistState: BaseState(
              isLoading: false,
              errorMessage: errorResponse.errorMessage,
            ),
          ),
        );
    }
  }

  Future<void> toggleWishlist(ProductEntity product) async {
    final item = WishlistItemEntity.fromProduct(product);
    final wasFavorite = state.isFavorite(item.id);
    final response = await _toggleWishlistUseCase.call(item);
    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<List<WishlistItemEntity>> successResponse:
        emit(
          state.copyWith(
            wishlistState: BaseState(
              isLoading: false,
              data: successResponse.data,
            ),
            message: wasFavorite
                ? AppStrings.removedFromWishlist
                : AppStrings.addedToWishlist,
          ),
        );
      case ErrorBaseResponse<List<WishlistItemEntity>> errorResponse:
        emit(
          state.copyWith(
            wishlistState: BaseState(
              isLoading: false,
              data: state.items,
              errorMessage: errorResponse.errorMessage,
            ),
          ),
        );
    }
  }

  Future<void> removeFromWishlist(int productId) async {
    final response = await _removeFromWishlistUseCase.call(productId);
    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<List<WishlistItemEntity>> successResponse:
        emit(
          state.copyWith(
            wishlistState: BaseState(
              isLoading: false,
              data: successResponse.data,
            ),
            message: AppStrings.removedFromWishlist,
          ),
        );
      case ErrorBaseResponse<List<WishlistItemEntity>> errorResponse:
        emit(
          state.copyWith(
            wishlistState: BaseState(
              isLoading: false,
              data: state.items,
              errorMessage: errorResponse.errorMessage,
            ),
          ),
        );
    }
  }

  Future<void> clearWishlist() async {
    final response = await _clearWishlistUseCase.call();
    if (isClosed) return;

    switch (response) {
      case SuccessBaseResponse<void>():
        emit(
          state.copyWith(
            wishlistState: const BaseState(isLoading: false, data: []),
            message: AppStrings.wishlistCleared,
          ),
        );
      case ErrorBaseResponse<void> errorResponse:
        emit(
          state.copyWith(
            wishlistState: BaseState(
              isLoading: false,
              data: state.items,
              errorMessage: errorResponse.errorMessage,
            ),
          ),
        );
    }
  }
}
