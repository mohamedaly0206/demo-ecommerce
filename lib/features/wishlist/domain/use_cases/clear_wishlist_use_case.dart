import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../repo/wishlist_repo_contract.dart';

@injectable
class ClearWishlistUseCase {
  final WishlistRepoContract _wishlistRepo;

  ClearWishlistUseCase(this._wishlistRepo);

  Future<BaseResponse<void>> call() {
    return _wishlistRepo.clearWishlist();
  }
}
