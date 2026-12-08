import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../security_storage/security_storage.dart';
import '../../core/errors/exceptions.dart';
import '../../core/values/api_endpoints.dart';
import '../../core/values/app_strings.dart';

@injectable
class ApiInterceptor extends Interceptor {
  final SecurityStorage _securityStorage;
  static const String _isRetryKey = 'isRetry';

  ApiInterceptor(this._securityStorage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra[AppStrings.noToken] == true) {
      return handler.next(options);
    }

    try {
      final String token = await _securityStorage.getSecuredString(
        AppStrings.token,
      );

      if (token.isNotEmpty) {
        options.headers[AppStrings.authorization] =
            '${AppStrings.bearer} $token';
      }

      return handler.next(options);
    } catch (e) {
      return handler.reject(
        DioException(
          requestOptions: options,
          error: const CacheException(errorMessage: 'cache_read_error'),
          type: DioExceptionType.unknown,
        ),
      );
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final requestOptions = err.requestOptions;
    final isUnauthorized = err.response?.statusCode == 401;
    final skipAuth = requestOptions.extra[AppStrings.noToken] == true;
    final alreadyRetried = requestOptions.extra[_isRetryKey] == true;

    if (!isUnauthorized || skipAuth || alreadyRetried) {
      return handler.next(err);
    }

    try {
      final refreshToken = await _securityStorage.getSecuredString(
        AppStrings.refreshToken,
      );

      if (refreshToken.isEmpty) {
        return handler.next(err);
      }

      // Use a clean Dio instance without this interceptor to avoid refresh loops.
      final refreshDio = Dio(
        BaseOptions(
          baseUrl: ApiEndpoints.baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      final refreshResponse = await refreshDio.post(
        ApiEndpoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );

      final data = refreshResponse.data as Map<String, dynamic>?;
      final newAccessToken = data?['accessToken'] as String?;
      final newRefreshToken = data?['refreshToken'] as String?;

      if (newAccessToken == null || newAccessToken.isEmpty) {
        await _clearTokens();
        return handler.next(err);
      }

      await _securityStorage.setSecuredString(AppStrings.token, newAccessToken);
      if (newRefreshToken != null && newRefreshToken.isNotEmpty) {
        await _securityStorage.setSecuredString(
          AppStrings.refreshToken,
          newRefreshToken,
        );
      }

      requestOptions.headers[AppStrings.authorization] =
          '${AppStrings.bearer} $newAccessToken';
      requestOptions.extra[_isRetryKey] = true;

      final retryResponse = await refreshDio.fetch(requestOptions);
      return handler.resolve(retryResponse);
    } catch (_) {
      await _clearTokens();
      return handler.next(err);
    }
  }

  Future<void> _clearTokens() async {
    await _securityStorage.deleteSecuredString(AppStrings.token);
    await _securityStorage.deleteSecuredString(AppStrings.refreshToken);
  }
}
