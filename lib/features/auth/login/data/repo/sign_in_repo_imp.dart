import 'package:demo_ecommerce/config/base_response/base_response.dart';
import 'package:demo_ecommerce/config/security_storage/security_storage.dart';
import 'package:demo_ecommerce/core/values/app_strings.dart';
import 'package:demo_ecommerce/features/auth/login/data/data_source/sign_in_remote_data_source_contract.dart';
import 'package:demo_ecommerce/features/auth/login/data/models/request/sign_in_data_request_dto.dart';
import 'package:demo_ecommerce/features/auth/login/data/models/response/sign_in_response_dto.dart';
import 'package:demo_ecommerce/features/auth/login/domain/entities/request/sign_in_data_request_entity.dart';
import 'package:demo_ecommerce/features/auth/login/domain/entities/response/sign_in_response_entity.dart';
import 'package:demo_ecommerce/features/auth/login/domain/repo/sign_in_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignInRepoContract)
class SignInRepoImp implements SignInRepoContract {
  final SignInRemoteDataSourceContract _signInRemoteDataSourceImp;
  final SecurityStorage _securityStorage;

  SignInRepoImp(this._signInRemoteDataSourceImp, this._securityStorage);

  @override
  Future<BaseResponse<SignInResponseEntity>> signIn({
    required SignInDataRequestEntity signInDataRequest,
  }) async {
    final response = await _signInRemoteDataSourceImp.signIn(
      signInDataRequest: SignInDataRequestDto.fromDomain(signInDataRequest),
    );

    switch (response) {
      case SuccessBaseResponse<SignInResponseDto> successResponse:
        final token = response.data.accessToken;
        if (token != null && token.isNotEmpty) {
          await _securityStorage.setSecuredString(AppStrings.token, token);
        }
        final refreshToken = response.data.refreshToken;
        if (refreshToken != null && refreshToken.isNotEmpty) {
          await _securityStorage.setSecuredString(
            AppStrings.refreshToken,
            refreshToken,
          );
        }
        return SuccessBaseResponse<SignInResponseEntity>(
          data: successResponse.data.toDomain(),
        );

      case ErrorBaseResponse<SignInResponseDto> errorResponse:
        return ErrorBaseResponse<SignInResponseEntity>(
          errorMessage: errorResponse.errorMessage,
        );
    }
  }
}
