import 'package:dartz/dartz.dart';
import 'package:zajel_run/features/auth/data/models/register_model/register_model.dart';
import 'package:zajel_run/core/error/errors.dart';

abstract class AuthRepository {
  Future<Either<Failure, RegisterModel>> register(Object data);
}
