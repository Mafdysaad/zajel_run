import 'package:dartz/dartz.dart';
import 'package:zajel_run/core/error/errors.dart';
import 'package:zajel_run/features/auth/data/models/login_model/login_model.dart';
import 'package:zajel_run/features/auth/domain/repo/auth_repository.dart';

class LoginUseCase {
  final AuthRepository authRepository;

  LoginUseCase({required this.authRepository});

  Future<Either<Failure, LoginModel>> call(Object data) {
    return authRepository.login(data);
  }
}
