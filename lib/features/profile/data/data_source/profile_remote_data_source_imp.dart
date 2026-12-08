import 'package:injectable/injectable.dart';

import '../../../../config/base_response/base_response.dart';
import '../../../../core/errors/failures.dart';
import '../api_client/profile_api_client.dart';
import '../models/user_dto.dart';
import 'profile_remote_data_source_contract.dart';

@Injectable(as: ProfileRemoteDataSourceContract)
class ProfileRemoteDataSourceImp implements ProfileRemoteDataSourceContract {
  final ProfileApiClient _profileApiClient;

  ProfileRemoteDataSourceImp(this._profileApiClient);

  @override
  Future<BaseResponse<UserDto>> getCurrentUser() async {
    try {
      final response = await _profileApiClient.getCurrentUser();
      return SuccessBaseResponse<UserDto>(data: response);
    } catch (e) {
      return ErrorBaseResponse<UserDto>(
        errorMessage: ServerFailure.failureHandler(e).errorMessage,
      );
    }
  }
}
