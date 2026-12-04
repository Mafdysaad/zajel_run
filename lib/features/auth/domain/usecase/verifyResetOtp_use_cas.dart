import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:zajel_run/core/error/errors.dart';

import 'package:zajel_run/features/auth/domain/repo/auth_repository.dart';

class VerifyresetotpUseCas {
  final AuthRepository authRepository;

  VerifyresetotpUseCas({required this.authRepository});

  Future<Either<Failure, void>> call(Object data) {
    return authRepository.verifyRessetOtp(data);
  }
}
