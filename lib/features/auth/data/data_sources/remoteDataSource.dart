import 'package:dio/dio.dart';
import 'package:zajel_run/features/auth/data/models/login_model/login_model.dart';
import 'package:zajel_run/features/auth/data/models/register_model/register_model.dart';
import 'package:zajel_run/core/network/api_client.dart';
import 'package:zajel_run/core/network/api_endpoints.dart';

class Remotedatasource {
  final ApiClient apiClient;
  const Remotedatasource({required this.apiClient});

  Future<RegisterModel> register(Object data) async {
    var respons = await apiClient.post(ApiEndpoints.register, data);
    return RegisterModel.fromJson(respons.data);
  }

  Future<LoginModel> login(Object data) async {
    var respons = await apiClient.post(ApiEndpoints.login, data);
    return LoginModel.fromJson(respons.data);
  }

  Future<String> forgotpassword(Object data) async {
    var respons = await apiClient.post(ApiEndpoints.forgotPassword, data);
    return respons.data["message"];
  }

  Future<void> verifyRessetOtp(Object data) async {
    await apiClient.post(ApiEndpoints.verifyResetOTp, data);
  }
}
