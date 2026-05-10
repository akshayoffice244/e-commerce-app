import 'package:get_storage/get_storage.dart';

class StorageProvider {
  static final _storage = GetStorage();

  static const String _accessToken = 'access_token';
  static const String _refreshToken = 'refresh_token';

  static Future<void> init() async {
    await GetStorage.init();
  }

  static Future<void> saveAccessToken(String token) async {
    await _storage.write(_accessToken, token);
  }

  static String? getAccessToken() {
    return _storage.read(_accessToken);
  }
  static Future<void> saveRefreshToken(String token) async {
    await _storage.write(_refreshToken, token);
  }

  static String? getRefreshToken() {
    return _storage.read(_refreshToken);
  }



  static Future<void> clearStorage() async {
    await _storage.erase();
  }
}
