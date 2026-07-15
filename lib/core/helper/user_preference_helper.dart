import 'package:shared_preferences/shared_preferences.dart';

class UserPreferenceHelper {
  static const String _accessTokenKey = 'access_token';

  static Future<bool> setAccessToken(String token) async {
    final preferences = await SharedPreferences.getInstance();
    return await preferences.setString(_accessTokenKey, token);
  }

  static Future<String> getAccessToken() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getString(_accessTokenKey) ?? '';
  }

  static Future<bool> hasAccessToken() async {
    final preferences = await SharedPreferences.getInstance();
    final token = preferences.getString(_accessTokenKey);
    return token != null && token.isNotEmpty;
  }

  static Future<bool> clearTokens() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.clear();
    return true;
  }
}
