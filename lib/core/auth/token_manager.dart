import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenManager {
  final FlutterSecureStorage storage;

  TokenManager({required this.storage});

  Future<void> saveLaravelToken(String token) async {
    await storage.write(key: 'token', value: token);
  }

  Future<String?> getLaravelToken() async {
    return await storage.read(key: 'token');
  }

  Future<void> deleteLaravelToken() async {
    await storage.delete(key: 'token');
  }
}
