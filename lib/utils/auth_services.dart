import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService {
  static const _storage = FlutterSecureStorage();

  static const String keyLoggedIn = 'isLoggedIn';
  static const String keyUserType = 'user_type';

  static Future<void> saveLogin(String userType) async {
    await _storage.write(key: keyLoggedIn, value: "true");
    await _storage.write(key: keyUserType, value: userType);
  }

  static Future<bool> isLoggedIn() async {
    final val = await _storage.read(key: keyLoggedIn);
    return val == "true";
  }

  static Future<String?> loggedUserType() async {
    return await _storage.read(key: keyUserType);
  }

  static Future<void> logout() async {
    await _storage.deleteAll();
  }
}
