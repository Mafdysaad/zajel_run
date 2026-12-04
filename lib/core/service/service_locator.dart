import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart';
import 'package:zajel_run/core/auth/token_manager.dart';
import 'package:zajel_run/core/network/api_constants.dart';

import 'package:zajel_run/core/network/api_interceptor.dart';
import 'package:zajel_run/core/network/api_client.dart';
import 'package:zajel_run/features/auth/data/data_sources/remoteDataSource.dart';
import 'package:zajel_run/features/auth/data/repo/auth_repository_impl.dart';
import 'package:zajel_run/features/auth/domain/repo/auth_repository.dart';
import 'package:zajel_run/features/auth/domain/usecase/forgot_password_use_case.dart';
import 'package:zajel_run/features/auth/domain/usecase/login_use_case.dart';
import 'package:zajel_run/features/auth/domain/usecase/register_use_case.dart';
import 'package:zajel_run/features/auth/domain/usecase/verifyResetOtp_use_cas.dart';
import 'package:zajel_run/features/auth/persention/viewmodle/manger/cubit/auth_cubit.dart';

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
  getIt.registerSingleton<Remotedatasource>(
    Remotedatasource(apiClient: getIt()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remotedatasource: getIt(), tokenManager: getIt()),
  );

  getIt.registerLazySingleton(() => RegisterUseCase(authRepository: getIt()));
  getIt.registerLazySingleton(() => LoginUseCase(authRepository: getIt()));
  getIt.registerLazySingleton(
    () => ForgotPasswordUseCase(authRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => VerifyresetotpUseCas(authRepository: getIt()),
  );

  getIt.registerFactory(
    () => AuthCubit(
      registerUseCase: getIt(),
      loginUseCase: getIt(),
      forgotPasswordUseCase: getIt(),
      verifyresetotpUseCas: getIt(),
    ),
  );
}
