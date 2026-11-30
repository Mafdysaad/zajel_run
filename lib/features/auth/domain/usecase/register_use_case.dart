import 'package:dartz/dartz.dart';
import 'package:zajel_run/core/error/errors.dart';
import 'package:zajel_run/features/auth/data/models/register_model/register_model.dart';
import 'package:zajel_run/features/auth/domain/repo/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository authRepository;

  RegisterUseCase({required this.authRepository});

  Future<Either<Failure, RegisterModel>> call(Object data) {
    return authRepository.register(data);
  }
}
