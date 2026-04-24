import '../services/storage_service.dart';

class AuthController {
  final StorageService _storage = StorageService();

  // LOGIN (versi belajar - fleksibel)
  Future<bool> login(String username, String password) async {
    if (username.trim().isNotEmpty && password.trim().isNotEmpty) {
      await _storage.saveLogin(true);
      return true;
    }
    return false;
  }

  // LOGOUT
  Future<void> logout() async {
    await _storage.saveLogin(false);
  }

  // CEK LOGIN
  Future<bool> isLoggedIn() async {
    return await StorageService.getLogin();
  }
}
