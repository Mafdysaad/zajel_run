import 'package:dartz/dartz.dart';
import 'package:zajel_run/auth/data/data_sources/remoteDataSource.dart';
import 'package:zajel_run/auth/data/models/register_model/register_model.dart';
import 'package:zajel_run/auth/domain/repo/auth_repository.dart';
import 'package:zajel_run/core/auth/token_manager.dart';
import 'package:zajel_run/core/error/errorhandler.dart';
import 'package:zajel_run/core/error/errors.dart';

class AuthRepositoryImpl extends AuthRepository {
  final Remotedatasource remotedatasource;
  final TokenManager tokenManager;

  new({required this.remotedatasource, required this.tokenManager});

  @override
  Future<Either<Failure, RegisterModel>> register(data) async {
    return ErrorHandler.execute(() async {
      var respon = await remotedatasource.register(data);
      await tokenManager.saveLaravelToken(respon.data!.token!);
      return respon;
    });
  }
}
