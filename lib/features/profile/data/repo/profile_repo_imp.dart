import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../../../../config/security_storage/security_storage.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/values/app_strings.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repo/profile_repo_contract.dart';
import '../data_source/profile_remote_data_source_contract.dart';
import '../models/user_dto.dart';

@Injectable(as: ProfileRepoContract)
class ProfileRepoImp implements ProfileRepoContract {
  final ProfileRemoteDataSourceContract _remoteDataSource;
  final SecurityStorage _securityStorage;

  ProfileRepoImp(this._remoteDataSource, this._securityStorage);

  @override
  Future<BaseResponse<UserEntity>> getCurrentUser() async {
    final response = await _remoteDataSource.getCurrentUser();
    switch (response) {
      case SuccessBaseResponse<UserDto> successResponse:
        return SuccessBaseResponse<UserEntity>(
          data: successResponse.data.toDomain(),
        );
      case ErrorBaseResponse<UserDto> errorResponse:
        return ErrorBaseResponse<UserEntity>(
          errorMessage: errorResponse.errorMessage,
        );
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final token = await _securityStorage.getSecuredString(AppStrings.token);
      return token.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<BaseResponse<void>> logout() async {
    try {
      await _securityStorage.deleteSecuredString(AppStrings.token);
      await _securityStorage.deleteSecuredString(AppStrings.refreshToken);
      return SuccessBaseResponse<void>(data: null);
    } catch (e) {
      return ErrorBaseResponse<void>(
        errorMessage: CacheFailure(e).errorMessage,
      );
    }
  }
}
