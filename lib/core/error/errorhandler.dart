import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import 'errors.dart';

class ErrorHandler {
  static Future<Either<Failure, T>> execute<T>(
    Future<T> Function() action,
  ) async {
    try {
      final result = await action();
      return Right(result);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      } else {
        return left(ServerFailure(e.toString()));
      }
    }
  }
}
