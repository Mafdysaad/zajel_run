import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:zajel_run/core/auth/token_manager.dart';
import 'package:zajel_run/core/network/api_constants.dart';
import 'package:zajel_run/core/network/api_endpoints.dart';
import 'package:zajel_run/core/network/api_interceptor.dart';
import 'package:zajel_run/core/network/api_client.dart';

final getIt = GetIt.instance;
Future<void> setup() async {
  //core
  getIt.registerSingleton<Dio>(Dio(BaseOptions(baseUrl: ApiConstants.baseUrl)));
  getIt.registerSingleton<FlutterSecureStorage>(FlutterSecureStorage());
  getIt.registerSingleton<TokenManager>(
    TokenManager(storage: getIt<FlutterSecureStorage>()),
  );
  getIt.registerSingleton<ApiClient>(
    ApiClient(
      dio: getIt<Dio>()
        ..interceptors.add(ApiInterceptor(tokenManager: getIt<TokenManager>())),
    ),
  );
}
