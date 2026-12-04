import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:zajel_run/features/auth/data/data_sources/remoteDataSource.dart';

import 'package:zajel_run/features/auth/data/models/login_model/login_model.dart';
import 'package:zajel_run/features/auth/data/models/register_model/register_model.dart';
import 'package:zajel_run/features/auth/domain/repo/auth_repository.dart';
import 'package:zajel_run/core/auth/token_manager.dart';
import 'package:zajel_run/core/error/errorhandler.dart';
import 'package:zajel_run/core/error/errors.dart';

class AuthRepositoryImpl extends AuthRepository {
  final Remotedatasource remotedatasource;
  final TokenManager tokenManager;

  AuthRepositoryImpl({
    required this.remotedatasource,
    required this.tokenManager,
  });

  @override
  Future<Either<Failure, RegisterModel>> register(Object data) async {
    return ErrorHandler.execute(() async {
      final response = await remotedatasource.register(data);
      await tokenManager.saveLaravelToken(response.data!.token!);
      return response;
    });
  }

  @override
  Future<Either<Failure, LoginModel>> login(Object data) async {
    return ErrorHandler.execute(() async {
      final response = await remotedatasource.login(data);
      await tokenManager.saveLaravelToken(response.data!.token!);
      return response;
    });
  }

  @override
  Future<Either<Failure, String>> forgotpassword(Object data) async {
    return ErrorHandler.execute(() async {
      final response = await remotedatasource.forgotpassword(data);
      return response;
    });
  }

  @override
  Future<Either<Failure, void>> verifyRessetOtp(Object data) async {
    return ErrorHandler.execute(() async {
      await remotedatasource.verifyRessetOtp(data);
    });
  }
}
