import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import 'package:zajel_run/features/auth/data/models/login_model/login_model.dart';
import 'package:zajel_run/features/auth/data/models/register_model/register_model.dart';
import 'package:zajel_run/core/error/errors.dart';

abstract class AuthRepository {
  Future<Either<Failure, RegisterModel>> register(Object data);
  Future<Either<Failure, LoginModel>> login(Object data);
  Future<Either<Failure, String>> forgotpassword(Object data);
  Future<Either<Failure, void>> verifyRessetOtp(Object data);
}
