import 'package:dio/dio.dart';
import 'package:zajel_run/core/auth/token_manager.dart';

class ApiInterceptor extends Interceptor {
  final TokenManager tokenManager;

  const ApiInterceptor({required this.tokenManager});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      // Remove any previously assigned token.
      options.headers.remove('Authorization');

      String? token = await tokenManager.getLaravelToken();

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }

      options.headers['Accept'] = 'application/json';

      // Set JSON content type only if not already specified.
      options.headers.putIfAbsent('Content-Type', () => 'application/json');

      handler.next(options);
    } catch (e) {
      handler.reject(DioException(requestOptions: options, error: e));
    }
  }
}
