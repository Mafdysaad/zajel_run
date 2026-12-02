import 'package:dartz/dartz.dart';
import 'package:zajel_run/core/error/errors.dart';

import 'package:zajel_run/features/auth/domain/repo/auth_repository.dart';

class ForgotPasswordUseCase {
  final AuthRepository authRepository;
  const ForgotPasswordUseCase({required this.authRepository});
  Future<Either<Failure, String>> call(Object data) {
    return authRepository.forgotpassword(data);
  }
}
