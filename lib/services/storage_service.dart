import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String keyUsername = "username";
  static const String keyPassword = "password";
  static const String keyIsLogin = "isLogin";

  // 🔥 REGISTER USER
  static Future<void> registerUser({
    required String username,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(keyUsername, username);
    await prefs.setString(keyPassword, password);

    // optional: langsung login setelah register
    await prefs.setBool(keyIsLogin, false);
  }

  // 🔥 LOGIN USER
  static Future<bool> loginUser({
    required String username,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final savedUser = prefs.getString(keyUsername);
    final savedPass = prefs.getString(keyPassword);

    // ❌ belum register
    if (savedUser == null || savedPass == null) {
      return false;
    }

    // ❌ salah login
    if (username != savedUser || password != savedPass) {
      return false;
    }

    // ✅ login sukses
    await prefs.setBool(keyIsLogin, true);
    return true;
  }

  // 🔥 CEK STATUS LOGIN
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyIsLogin) ?? false;
  }

  // 🔥 LOGOUT
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyIsLogin, false);
  }

  static Future<bool> getLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isLogin") ?? false;
  }

  Future<void> saveLogin(bool bool) async {}
}
