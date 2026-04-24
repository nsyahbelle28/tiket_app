// lib/services/api_service.dart - MOCK VERSION
import 'dart:async';

class ApiService {
  // Simpan data user sementara
  static final Map<String, String> _users = {};

  Future<bool> register(String username, String password) async {
    print("========== MOCK REGISTER ==========");
    print("Username: $username");
    print("Password: $password");

    // Simulasi delay jaringan
    await Future.delayed(const Duration(seconds: 1));

    // Cek apakah username sudah ada
    if (_users.containsKey(username)) {
      print("❌ Username sudah ada");
      return false;
    }

    // Simpan user
    _users[username] = password;
    print("✅ Register berhasil!");
    print("Users: $_users");
    return true;
  }

  Future<bool> login(String username, String password) async {
    print("========== MOCK LOGIN ==========");
    print("Username: $username");

    await Future.delayed(const Duration(seconds: 1));

    if (_users[username] == password) {
      print("✅ Login berhasil!");
      return true;
    } else {
      print("❌ Login gagal!");
      return false;
    }
  }
}
