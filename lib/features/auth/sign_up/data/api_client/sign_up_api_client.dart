import 'package:demo_ecommerce/core/values/api_endpoints.dart';
import 'package:demo_ecommerce/core/values/app_strings.dart';
import 'package:demo_ecommerce/features/auth/sign_up/data/models/request/sign_up_request.dart';
import 'package:demo_ecommerce/features/auth/sign_up/data/models/response/sign_up_response.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';


@lazySingleton
class SignUpApiClient {
  final Dio _dio;

  SignUpApiClient(this._dio);

  Future<SignUpResponse> signUp(SignUpRequest signUpDataRequest) async {
    final response = await _dio.post(
      ApiEndpoints.signUp,
      data: signUpDataRequest.toJson(),
      options: Options(extra: {AppStrings.noToken: true}),
    );

    return SignUpResponse.fromJson(response.data);
  }
}
