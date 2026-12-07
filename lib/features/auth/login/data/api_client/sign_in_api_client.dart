import 'package:dio/dio.dart';
import 'package:demo_ecommerce/core/values/api_endpoints.dart';
import 'package:demo_ecommerce/core/values/app_strings.dart';
import 'package:demo_ecommerce/features/auth/login/data/models/request/sign_in_data_request_dto.dart';
import 'package:demo_ecommerce/features/auth/login/data/models/response/sign_in_response_dto.dart';
import 'package:injectable/injectable.dart';


@lazySingleton
class SignInApiClient {
  final Dio _dio;

  SignInApiClient(this._dio);

  Future<SignInResponseDto> signIn(
    SignInDataRequestDto signInDataRequest,
  ) async {
    final response = await _dio.post(
      ApiEndpoints.login,
      data: signInDataRequest.toJson(),
      options: Options(extra: {AppStrings.noToken: true}),
    );

    return SignInResponseDto.fromJson(response.data);
  }
}
