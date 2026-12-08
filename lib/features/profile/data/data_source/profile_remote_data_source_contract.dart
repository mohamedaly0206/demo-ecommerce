import '../../../../config/base_response/base_response.dart';
import '../models/user_dto.dart';

abstract class ProfileRemoteDataSourceContract {
  Future<BaseResponse<UserDto>> getCurrentUser();
}
