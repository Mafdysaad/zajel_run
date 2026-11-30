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
}
