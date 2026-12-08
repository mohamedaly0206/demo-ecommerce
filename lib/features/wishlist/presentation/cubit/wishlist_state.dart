import 'package:equatable/equatable.dart';

import '../../../../config/base_state/base_state.dart';
import '../../domain/entities/wishlist_item_entity.dart';

class WishlistState extends Equatable {
  final BaseState<List<WishlistItemEntity>> wishlistState;
  final String? message;

  const WishlistState({
    this.wishlistState = const BaseState<List<WishlistItemEntity>>(),
    this.message,
  });

  List<WishlistItemEntity> get items => wishlistState.data ?? const [];

  bool get isEmpty => items.isEmpty;

  int get itemCount => items.length;

  bool isFavorite(int productId) => items.any((item) => item.id == productId);

  WishlistState copyWith({
    BaseState<List<WishlistItemEntity>>? wishlistState,
    String? message,
  }) {
    return WishlistState(
      wishlistState: wishlistState ?? this.wishlistState,
      message: message,
    );
  }

  @override
  List<Object?> get props => [wishlistState, message];
}
