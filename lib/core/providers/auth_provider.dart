import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/local_data_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  final LocalDataService _localDataService = LocalDataService();

  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;

  /// Login using local JSON (email & password)
  Future<bool> login(String email, String password) async {
    final users = await _localDataService.loadUsers();
    try {
      final found = users.firstWhere(
          (u) => u.email == email && (u.password ?? '') == password);
      _user = found;
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Logout
  void logout() {
    _user = null;
    notifyListeners();
  }
}
