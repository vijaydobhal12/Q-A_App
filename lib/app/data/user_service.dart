import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  static const String _userKey = 'user';

  Future<void> saveUser(String phone) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, phone);
  }

  Future<String?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userKey);
  }

  Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }
}
