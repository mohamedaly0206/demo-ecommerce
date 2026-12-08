import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/values/api_endpoints.dart';
import '../models/user_dto.dart';

@lazySingleton
class ProfileApiClient {
  final Dio _dio;

  ProfileApiClient(this._dio);

  Future<UserDto> getCurrentUser() async {
    final response = await _dio.get(ApiEndpoints.currentUser);
    return UserDto.fromJson(response.data as Map<String, dynamic>);
  }
}
