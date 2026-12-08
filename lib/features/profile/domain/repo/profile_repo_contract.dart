import '../../../../config/base_response/base_response.dart';
import '../entities/user_entity.dart';

abstract class ProfileRepoContract {
  Future<BaseResponse<UserEntity>> getCurrentUser();
  Future<bool> isLoggedIn();
  Future<BaseResponse<void>> logout();
}
