import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;
  const ApiClient({required this._dio});

  Future<Response<dynamic>> get(String endpoint, String token) async {
    return await _dio.get(
      endpoint,
      options: Options(
        headers: {
          "content-Type": "application/json",
          "Authorization": "Bearer$token",
        },
      ),
    );
  }

  Future<Response<dynamic>> put(String endpoint, String token) async {
    return await _dio.get(
      endpoint,
      options: Options(
        headers: {
          "content-Type": "application/json",
          "Authorization": "Bearer$token",
        },
      ),
    );
  }

  Future<Response<dynamic>> post(String endpoint, Object data) async {
    return await _dio.post(endpoint, data: data);
  }

  Future<Response<dynamic>> delet(String endpoint, String token) async {
    return await _dio.get(
      endpoint,
      options: Options(
        headers: {
          "content-Type": "application/json",
          "Authorization": "Bearer$token",
        },
      ),
    );
  }
}
